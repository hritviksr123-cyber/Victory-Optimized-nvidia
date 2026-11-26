@echo off
setlocal
cd /d "%~dp0"

REM Conservative laptop profile: only documented, low-risk settings.
REM These paths are supplied by the user and kept outside this repository.
set "VICTORY_GAME_DIR=F:\gta6"
set "VICTORY_CACHE_DIR=F:\Storage\cache"
set "VICTORY_DATA_DIR=F:\Storage\data"

REM Measured lookup-cache optimization; results may differ by GPU.
set "VICTORY_LOOKUP_CACHE=1"

REM Required by this fork's README for correct water read-back.
set "VICTORY_TEXTURE_BACK=1"

if not exist "F:\gta6\game_scarlett_master.exe" (
    echo.
    echo Game executable not found:
    echo F:\gta6\game_scarlett_master.exe
    echo Check the game path before launching.
    echo.
    pause
    exit /b 1
)

if not exist "target\release\victory.exe" (
    echo.
    echo victory.exe was not found.
    echo Build it first with:
    echo cargo build --release -p victory
    echo.
    pause
    exit /b 1
)

if not exist "F:\Storage\cache" mkdir "F:\Storage\cache"
if not exist "F:\Storage\data" mkdir "F:\Storage\data"

echo Starting Victory with the conservative laptop profile...
echo Cache: F:\Storage\cache
echo Data:  F:\Storage\data
echo.
target\release\victory.exe run "F:\gta6\game_scarlett_master.exe" --execute

echo.
echo Victory has exited. Check the console output above for errors.
pause
