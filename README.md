# Victory Optimized (NVIDIA)

A conservative runtime profile for the supplied Victory fork source.

## Included profile files

- `Launch-Optimized.bat` — Windows launcher.
- `OPTIMIZATION-NOTES.md` — explains the selected runtime switches and limitations.

## Build

From the repository root, run:

```powershell
cargo build --release -p victory
```

Then run `Launch-Optimized.bat`.

The launcher expects the game executable at `F:\\gta6\\game_scarlett_master.exe` and sets the storage paths through the existing `victory.toml`.

**Important:** This profile does not include the original Victory source tree or a prebuilt executable yet. Add the source files from the supplied optimized ZIP before building.
