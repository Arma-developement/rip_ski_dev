# RIP Ski MP fix: test notes (branch `mp-fix`)

Build: `.\build.ps1` makes `D:\Dev\Mods\DevLocal\@rip_skis_dev`. Load it **instead of** the
released `@rip_skis`, on the server and on every client.

## Cause found (2026-12-05)

The three ski poses were made without the ~0.9 m the Arma soldier's skeleton needs to stand on
its feet (the model's origin is near the pelvis). With skis off, `switchMove "RIP_SKI_Stance"`
put the pelvis at 0.01 instead of 0.92, and the foot at -0.95 instead of -0.09. RIP hides it by
lifting the unit on the skier's machine; other machines keep the unit on the ground, so they
see it buried to the waist.

Fix (first try): the **pelvis** (the root bone; the rest are relative to their parent) raised by **0.768 m** (`tools/rtm.js`). That is
0.863 m (the foot difference) + 0.035 (`RIP_SKI_skiThick`) − 0.13 (`RIP_SKI_bootGap`), the
same height RIP's lift gave on the skier's machine. RIP's own lift measurement then comes out
at about zero, so no script change is needed for the height.

Check in SP with skis off: after `player switchMove "RIP_SKI_Stance"` the pelvis should be at
about 0.78 and the foot at about -0.18 (`player selectionPosition "pelvis"` / `"leftfoot"`).

## Switches (debug console, no rebuild)

| Variable | Set on | Default | Meaning |
|---|---|---|---|
| `RIP_SKI_moveMode` | skier's machine (local exec) | `1` | 1 = one `setVelocityTransformation` per frame; 0 = Roul's original `setDir` + `setPosASL` + `setVelocity` |
| `RIP_SKI_noLift` | skier's machine | `false` | true = no lift: the unit stays at snow level |
| `RIP_SKI_netDebug` | any machine | `false` | true = yellow readout over every skier within 150 m |

Readout: `name  LOCAL/remote  ATL <height above terrain>  lift <skier's lift>  spd <km/h> vz <m/s>  <animation>`.

## What to try (dedicated server + 2 clients: A skis, B watches)

1. Both set `RIP_SKI_netDebug = true`.
2. A skis with `RIP_SKI_moveMode = 0` (original). B notes: jitter? buried? B's ATL for A vs A's own ATL.
3. A sets `RIP_SKI_moveMode = 1`. Same notes.
4. A sets `RIP_SKI_noLift = true` (in either mode). Does B still see A buried?
5. Screenshots of B's view, with the readout, help most.

What the numbers tell us:
- B's ATL near 0 or negative while A's is positive: B's machine puts A on (or in) the ground, so
  the height isn't getting through. The cure is in the animation or the movement method.
- B's ATL matches A's but A still looks buried: the pose itself draws low on B's machine, so
  look at the animations.
- B's speed jumping between 0 and the real speed: the jitter comes from extrapolation.

## Second try (after the SP ski test)

With 0.768 m, RIP's measured lift still came out at 0.23 (ATL 0.16) and the boots went at least
10 cm through the skis. Now:
- `RIP_SKI_fixedLift` (XEH_preInit) replaces the measured lift with `bootGap - skiThick`, so the
  unit sits at snow level (ATL 0) on every machine. `-1` restores the measured lift.
- The pelvis is raised by **0.998 m** = 0.768 + 0.16 (the lost lift) + 0.10 (boots onto the skis), then 3 cm lower after an SP check (boots were 3 cm above the bindings).

## Third try: ski and pole jitter on remote skiers

Seen in MP: movement smooth and the height right, but other players saw the skis and poles
jump ahead of and behind the skier. Attached objects follow a remote unit's network position,
while its body is drawn where the engine smooths it to.

`RIP_SKI_propMode` (set on the **watcher's** machine, default `1`):
- `1`: the skis and poles aren't attached. Every frame they are placed at the body's drawn
  transform (`modelToWorldVisualWorld`, `vectorModelToWorldVisual`). The poles' grip is still
  taken from the hand-bone anchors, measured in the body's frame. Beyond `RIP_SKI_animDist`
  (250 m) the props are attached once where they are, as before.
- `0`: Roul's original `attachTo` every frame.

To try: B watches A ski past and toggles `RIP_SKI_propMode` between 1 and 0 in the debug
console (local exec). Look at the skis under the boots and the poles in the hands.

Result (2026-12-05, MP): with mode 1 the skis and poles no longer jitter for the watcher. All three MP problems (burial, movement jitter, prop jitter) are fixed.

## Switches removed (2026-12-05)

After the MP tests passed, `RIP_SKI_moveMode`, `RIP_SKI_noLift`, `RIP_SKI_netDebug` and `RIP_SKI_propMode`
were removed: the fixed behaviour (setVelocityTransformation, props placed at the drawn body) is
now the only one, and the readout is gone. The sections above describe the tests as they were run.
`RIP_SKI_fixedLift` stays: it is part of the fix, not a test switch.
