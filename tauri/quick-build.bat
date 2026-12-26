@echo off
echo ========================================
echo Zener - Quick Production Build
echo ========================================
echo.

echo [1/2] Installing dependencies...
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo.

echo [2/2] Building standalone executable...
echo This may take several minutes...
echo.

call npm run build:windows

if errorlevel 1 (
    echo.
    echo ERROR: Build failed
    pause
    exit /b 1
)

echo.
echo ========================================
echo Build completed successfully!
echo.
echo The standalone executable can be found at:
echo src-tauri\target\release\zener.exe
echo Copy it to ..\zener.exe
echo (ARM64: run "npm run build:windows:arm64" and copy the exe to ..\zener-arm64.exe)
echo ========================================
echo.
pause
