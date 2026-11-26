# Conservative laptop optimization profile

This profile is intended for the user's laptop:
- NVIDIA GeForce RTX 5070 Laptop GPU, 8 GB VRAM
- Intel Core Ultra 9 275HX
- 32 GB system RAM
- Windows desktop resolution reported as 2560 x 1600

## What the launcher changes

- Sets `VICTORY_LOOKUP_CACHE=1`. The repository's README reports an approximately 14 ms/frame improvement in one developer test on an RTX 4070 12 GB desktop. This is a measured result on that test system, **not a performance promise for this laptop**.
- Sets `VICTORY_TEXTURE_BACK=1`, which this fork's README says is needed for correct water read-back behavior.
- Sets the user's game, cache, and data paths through documented environment variables:
  - `F:\gta6`
  - `F:\Storage\cache`
  - `F:\Storage\data`

## Intentionally not enabled

No experimental VRAM placement, heap synchronization, shader instruction, queue, texture streaming, ray tracing, or memory-capacity switches are enabled. The README's performance tests were run on a different desktop GPU, and some experimental options are explicitly unmeasured or known to cause rendering problems. An 8 GB laptop GPU should not be given aggressive memory settings blindly.

## Build and run

From the repository folder:

```powershell
cargo build --release -p victory
```

Then run `Launch-Optimized.bat`.

## Important limitations

- The repository's own status notes describe this fork as experimental, with low frame rates and unresolved GPU device-loss issues on its developer test PC.
- The Windows desktop resolution of 2560 x 1600 does not prove that the game itself is rendering at that resolution.
- Shader caching can reduce repeated first-use stutter; it does not necessarily improve steady-state FPS.
- This profile does not promise a specific frame rate, fix loading hangs, or change the game's graphics settings.
- The launcher does not modify the game files or delete existing caches.
