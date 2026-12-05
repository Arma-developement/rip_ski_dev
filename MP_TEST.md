# RIP Ski MP fix: test notes (branch `mp-fix`)

Build: `.\build.ps1` makes `D:\Dev\Mods\DevLocal\@rip_skis_dev`. Load it **instead of** the
released `@rip_skis`, on the server and on every client.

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
