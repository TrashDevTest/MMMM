@echo off
chcp 65001 >nul
title MAGL v2.1.0 - Uninstaller

echo.

echo             MAGL v2.1.0 - Uninstall

echo.

echo Checking administrator privileges...
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ❌ ERROR: Run as Administrator!
    echo.
    pause
    exit /b
)

echo ✅ Administrator privileges confirmed
echo.

echo Searching for running MAGL processes...
tasklist /fi "imagename eq MAGL.exe" | find /i "MAGL.exe" >nul
if %errorLevel% == 0 (
    echo Stopping MAGL process...
    taskkill /f /im MAGL.exe >nul 2>&1
    if %errorLevel% == 0 (
        echo ✅ MAGL process stopped
    ) else (
        echo ❌ Failed to stop MAGL process
    )
    timeout /t 2 /nobreak >nul
) else (
    echo ℹ️ No running MAGL processes found
)

echo Removing startup shortcut...
set "shortcut_path=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\MAGL.lnk"

if exist "%shortcut_path%" (
    del "%shortcut_path%" >nul 2>&1
    if %errorLevel% == 0 (
        echo ✅ Startup shortcut removed
    ) else (
        echo ❌ Failed to remove startup shortcut
    )
) else (
    echo ℹ️ Startup shortcut not found
)

echo Removing settings file...
cd /d "%~dp0"
if exist "magl_settings.cfg" (
    del "magl_settings.cfg" >nul 2>&1
    if %errorLevel% == 0 (
        echo ✅ Settings file removed
    ) else (
        echo ❌ Failed to remove settings file
    )
) else (
    echo ℹ️ Settings file not found
)

echo.
echo           UNINSTALLATION COMPLETE!
echo.
echo ✅ MAGL has been completely uninstalled!
echo.
echo    Note: MAGL.exe file is kept for future use
echo    Delete the entire folder manually if needed
echo.
pause