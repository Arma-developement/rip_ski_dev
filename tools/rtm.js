// Reads a binarised Arma RTM (BMTR v5) and optionally raises the whole pose.
// Layout from https://wiki.arma3.io/topics/Rtm_Binarised_File_Format.html
//   node rtm.js <file.rtm>                        print header, frame times and a few bones
//   node rtm.js <in.rtm> <out.rtm> <dy> [bones]   write a copy with the root bone moved up by dy m
// Bone translations are relative to the parent bone, so raising the root (pelvis, the default)
// raises the whole body; raising every bone would add up down each limb. [bones] is a
// comma-separated list to override.
// Compressed (LZO) frames are read, and written back uncompressed (flag 0, allowed in v5).
'use strict';
const fs = require('fs');

function halfToFloat(h) {
    const s = (h & 0x8000) ? -1 : 1, e = (h & 0x7C00) >> 10, f = h & 0x03FF;
    if (e === 0) return s * Math.pow(2, -14) * (f / 1024);
    return s * Math.pow(2, e - 15) * (1 + f / 1024);
}
function floatToHalf(v) {
    const f32 = new Float32Array(1), u32 = new Uint32Array(f32.buffer);
    f32[0] = v;
    const x = u32[0], sign = (x >>> 16) & 0x8000;
    const e = ((x >>> 23) & 0xFF) - 127 + 15;
    let m = x & 0x7FFFFF;
    if (e <= 0) {
        if (e < -10) return sign;
        m = (m | 0x800000) >> (1 - e);
        return sign | ((m + 0x1000) >> 13);
    }
    if (e >= 31) throw new Error('value too large for half: ' + v);
    let h = sign | (e << 10) | (m >> 13);
    if (m & 0x1000) h += 1;
    return h;
}

// LZO1X decompression (port of minilzo lzo1x_decompress_safe). Returns { out, end }.
function lzo1x(src, ip, outLen) {
    const out = Buffer.alloc(outLen);
    let op = 0, t = 0, m = 0;
    const lit = (n) => { for (let i = 0; i < n; i++) out[op++] = src[ip++]; };
    const cpy = (n) => { for (let i = 0; i < n; i++) { out[op] = out[m]; op++; m++; } };
    let state;
    if (src[ip] > 17) {
        t = src[ip++] - 17;
        if (t < 4) { state = 'match_next'; } else { lit(t); state = 'first_literal_run'; }
    } else state = 'loop';
    for (;;) {
        switch (state) {
            case 'loop':
                t = src[ip++];
                if (t >= 16) { state = 'match'; break; }
                if (t === 0) { while (src[ip] === 0) { t += 255; ip++; } t += 15 + src[ip++]; }
                lit(t + 3);
                state = 'first_literal_run';
                break;
            case 'first_literal_run':
                t = src[ip++];
                if (t >= 16) { state = 'match'; break; }
                m = op - (1 + 0x0800) - (t >> 2) - (src[ip++] << 2);
                cpy(3);
                state = 'match_done';
                break;
            case 'match':
                if (t >= 64) {
                    m = op - 1 - ((t >> 2) & 7) - (src[ip++] << 3);
                    t = (t >> 5) - 1;
                } else if (t >= 32) {
                    t &= 31;
                    if (t === 0) { while (src[ip] === 0) { t += 255; ip++; } t += 31 + src[ip++]; }
                    m = op - 1 - ((src[ip] >> 2) + (src[ip + 1] << 6)); ip += 2;
                } else if (t >= 16) {
                    m = op - ((t & 8) << 11);
                    t &= 7;
                    if (t === 0) { while (src[ip] === 0) { t += 255; ip++; } t += 7 + src[ip++]; }
                    m -= (src[ip] >> 2) + (src[ip + 1] << 6); ip += 2;
                    if (m === op) {
                        if (op !== outLen) throw new Error(`LZO ended at ${op}, expected ${outLen}`);
                        return { out, end: ip };
                    }
                    m -= 0x4000;
                } else {
                    m = op - 1 - (t >> 2) - (src[ip++] << 2);
                    cpy(2);
                    state = 'match_done';
                    break;
                }
                if (m < 0) throw new Error('LZO back-reference before start');
                cpy(t + 2);
                state = 'match_done';
                break;
            case 'match_done':
                t = src[ip - 2] & 3;
                if (t === 0) { state = 'loop'; break; }
                state = 'match_next';
                break;
            case 'match_next':
                lit(t);
                t = src[ip++];
                state = 'match';
                break;
        }
        if (op > outLen) throw new Error('LZO output overrun');
    }
}

function parse(buf) {
    let o = 0;
    const u32 = () => { const v = buf.readUInt32LE(o); o += 4; return v; };
    if (buf.toString('ascii', 0, 4) !== 'BMTR') throw new Error('not BMTR');
    o = 4;
    const version = u32();
    if (version !== 5) throw new Error('only version 5 handled, got ' + version);
    o += 1;
    const disp = [buf.readFloatLE(o), buf.readFloatLE(o + 4), buf.readFloatLE(o + 8)]; o += 12;
    const nFrames = u32(); u32(); u32(); const nBones = u32();
    const bones = [];
    for (let i = 0; i < nBones; i++) { const e = buf.indexOf(0, o); bones.push(buf.toString('ascii', o, e)); o = e + 1; }
    u32(); const nProps = u32();
    for (let i = 0; i < nProps; i++) {
        u32(); let e = buf.indexOf(0, o); o = e + 1; o += 4; e = buf.indexOf(0, o); o = e + 1;
    }
    const headEnd = o; // everything up to here is copied as is
    // An array: ulong count, byte flag (0 raw, 2 LZO), data of count * size bytes
    const readArray = (size) => {
        const count = u32(); const flag = buf[o]; o += 1;
        const len = count * size;
        if (flag === 0) { const d = buf.subarray(o, o + len); o += len; return { count, data: Buffer.from(d) }; }
        if (flag === 2) { const r = lzo1x(buf, o, len); o = r.end; return { count, data: r.out }; }
        throw new Error('unknown compression flag ' + flag);
    };
    const times = readArray(4);
    const frames = [];
    for (let f = 0; f < nFrames; f++) frames.push(readArray(14));
    if (o !== buf.length) throw new Error(`parsed to ${o} of ${buf.length} bytes`);
    return { version, disp, nFrames, bones, headEnd, times, frames };
}

function write(buf, r) {
    const parts = [buf.subarray(0, r.headEnd)];
    const arr = (a) => { const h = Buffer.alloc(5); h.writeUInt32LE(a.count, 0); h[4] = 0; parts.push(h, a.data); };
    arr(r.times);
    r.frames.forEach(arr);
    return Buffer.concat(parts);
}

const [, , inFile, outFile, dyArg, boneArg] = process.argv;
const buf = fs.readFileSync(inFile);
const r = parse(buf);
// translation of bone b in frame f: 3 halves after the 4-short quaternion
const pos = (f, b) => [0, 1, 2].map(k => halfToFloat(r.frames[f].data.readUInt16LE(b * 14 + 8 + 2 * k)));
if (!outFile) {
    const times = []; for (let i = 0; i < r.times.count; i++) times.push(r.times.data.readFloatLE(i * 4));
    console.log({ disp: r.disp, nFrames: r.nFrames, nBones: r.bones.length, times });
    const quat = (f, b) => [0, 1, 2, 3].map(k => r.frames[f].data.readInt16LE(b * 14 + 2 * k) / 16384);
    for (const name of ['pelvis', 'spine3', 'head', 'leftfoot', 'rightfoot', 'lefttoebase', 'righttoebase', 'lefthand', 'weapon', 'launcher']) {
        const b = r.bones.indexOf(name);
        if (b >= 0) console.log(name.padEnd(13), r.frames.map((_, f) => 't ' + pos(f, b).map(v => v.toFixed(3)).join(', ') + '  q ' + quat(f, b).map(v => v.toFixed(3)).join(', ')).join(' | '));
    }
    let minY = Infinity;
    r.frames.forEach((_, f) => r.bones.forEach((_, b) => { minY = Math.min(minY, pos(f, b)[1]); }));
    console.log('lowest bone Y over all frames:', minY.toFixed(3));
} else if (dyArg === 'copy') {
    // node rtm.js in.rtm out.rtm copy <bones> <source.rtm>: those bones take their value from the source's first
    // frame, in every frame. Note "no rotation, no offset" is NOT a neutral pose for every bone: the launcher's
    // zero is a spot about 1 m to the side, lying flat; every Arma animation moves it onto the back.
    const names = (boneArg || '').split(',').filter(Boolean);
    const srcFile = process.argv[6];
    if (!names.length || !srcFile) throw new Error('copy needs a bone list and a source rtm');
    const s = parse(fs.readFileSync(srcFile));
    for (const n of names) {
        const b = r.bones.indexOf(n), sb = s.bones.indexOf(n);
        if (b < 0 || sb < 0) throw new Error('no bone ' + n);
        const val = s.frames[0].data.subarray(sb * 14, sb * 14 + 14);
        for (const fr of r.frames) val.copy(fr.data, b * 14);
    }
    fs.writeFileSync(outFile, write(buf, r));
    console.log(`wrote ${outFile}: ${names.join(',')} copied from ${srcFile} into ${r.nFrames} frames`);
} else {
    const dy = parseFloat(dyArg);
    const names = (boneArg || 'pelvis').split(',');
    const idx = names.map(n => { const i = r.bones.indexOf(n); if (i < 0) throw new Error('no bone ' + n); return i; });
    let worst = 0;
    for (const fr of r.frames) for (const b of idx) {
        const at = b * 14 + 8 + 2; // Y (up)
        const y = halfToFloat(fr.data.readUInt16LE(at)), h = floatToHalf(y + dy);
        worst = Math.max(worst, Math.abs(halfToFloat(h) - (y + dy)));
        fr.data.writeUInt16LE(h, at);
    }
    fs.writeFileSync(outFile, write(buf, r));
    console.log(`wrote ${outFile}: ${names.join(',')} raised by ${dy} m in ${r.nFrames} frames (worst rounding ${worst.toFixed(4)} m)`);
}
