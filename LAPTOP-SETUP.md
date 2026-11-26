# Laptop setup and safe performance checklist

This guide accompanies `Launch-Optimized.bat`. It is tailored to an RTX 5070 Laptop GPU with 8 GB VRAM, an Intel Core Ultra 9 275HX, and 32 GB RAM.

## Before launching

1. Connect the laptop to its AC power adapter.
2. In Windows Settings, open **System → Power & battery** and choose **Best performance** while plugged in, if that option is available.
3. In **Settings → System → Display → Graphics**, add the built `victory.exe` and choose **High performance** so Windows prefers the NVIDIA GPU.
4. Close unnecessary GPU-heavy apps, browser tabs, screen recorders, and overlays while testing.
5. Keep the game and Victory storage on a healthy SSD. Do not delete the existing cache as a troubleshooting shortcut.

## Run the profile

Build once:

```powershell
cd C:\Users\hritv\Victory-Optimized-nvidia
cargo build --release -p victory
```

Then double-click `Launch-Optimized.bat`.

## Resolution and graphics

Windows reported a desktop mode of 2560 x 1600. That is not necessarily the game's internal render resolution. First check whether the game exposes its own display or render-scale setting. If it does, test a lower resolution or render scale and compare the same scene. Avoid changing several settings at once.

If graphics options are available, reduce texture quality first if dedicated GPU memory is near its limit; then test shadows and reflections. Do not force undocumented environment variables or large VRAM allocations.

## Measure before changing more

For a repeatable test, use the same scene and note:
- approximate FPS or whether the window caption reports it
- whether the problem is low FPS, stutter, or a loading stall
- Task Manager → Performance → GPU: dedicated GPU memory and GPU utilization
- Task Manager → Performance → Memory: committed memory

If the game freezes or the GPU resets, stop testing and keep the console output and the newest log. Do not repeatedly relaunch into a failing save or delete the cache.

## What this profile does not do

It does not overclock or undervolt the laptop, edit the registry, disable security features, alter game files, or enable experimental memory/driver switches. It cannot guarantee a particular FPS or fix known bugs in this experimental compatibility layer.
