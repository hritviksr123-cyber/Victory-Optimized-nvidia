@echo off
setlocal
cd /d "%~dp0"

REM Keep the measured low-risk lookup-cache optimization enabled.
set "VICTORY_LOOKUP_CACHE=1"

REM Required by the fork README for correct water read-back.
set "VICTORY_TEXTURE_BACK=1"

if not exist "target\release\victory.exe" (
    echo.
    echo victory.exe was not found.
    echo Build it first with:
    echo cargo build --release -p victory
    echo.
    pause
    exit /b 1
)

target\release\victory.exe run "F:\gta6\game_scarlett_master.exe" --execute

echo.
echo Victory has exited. Check the console output above for errors.
pause
