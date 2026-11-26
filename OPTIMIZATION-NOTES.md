# Victory optimized launch profile

This is a conservative runtime profile for the supplied Victory source.

## Selected switches

- `VICTORY_LOOKUP_CACHE=1`: enables the per-thread lookup cache. The source diagnostics reported an approximately 14 ms/frame improvement in one developer test run, with substantial uncertainty.
- `VICTORY_TEXTURE_BACK=1`: enables texture read-back required for water behavior described in the source README.

No experimental VRAM allocation, indirect-window, queue, or texture-streaming switches are enabled. This avoids blindly applying high-memory presets to an 8 GB laptop GPU.

## Build and run

```powershell
cargo build --release -p victory
```

Then double-click `Launch-Optimized.bat`.

The launcher expects:
- Game executable: `F:\\gta6\\game_scarlett_master.exe`
- Storage: `F:\\Storage` (configure in `victory.toml`)

## Limitations

- This profile does not guarantee a particular FPS or eliminate loading hangs.
- It is not a prebuilt executable.
- The source fork is experimental; results on an RTX 5070 laptop with 8 GB VRAM may differ from developer test systems.
