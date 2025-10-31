@echo off
chcp 65001 >nul
title MAGL v2.1.0 - Installer

echo.
echo ╔══════════════════════════════════════════════╗
echo ║              MAGL v2.1.0 - Install           ║
echo ║    Mic Auto Gain Lock - Автофиксатор громкости ║
echo ╚══════════════════════════════════════════════╝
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

cd /d "%~dp0"
echo Current folder: %CD%
echo.

echo Checking MAGL.exe...
if not exist "%~dp0MAGL.exe" (
    echo ❌ ERROR: MAGL.exe not found in current folder!
    echo.
    pause
    exit /b
)

echo ✅ MAGL.exe found
echo.

echo Creating startup shortcut with -tray parameter...
set SCRIPT="%TEMP%\%RANDOM%-%RANDOM%-%RANDOM%-%RANDOM%.vbs"

echo Set oWS = WScript.CreateObject("WScript.Shell") > %SCRIPT%
echo sLinkFile = "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\MAGL.lnk" >> %SCRIPT%
echo Set oLink = oWS.CreateShortcut(sLinkFile) >> %SCRIPT%
echo oLink.TargetPath = "%~dp0MAGL.exe" >> %SCRIPT%
echo oLink.Arguments = "-tray" >> %SCRIPT%
echo oLink.WorkingDirectory = "%~dp0" >> %SCRIPT%
echo oLink.Description = "MAGL - Mic Auto Gain Lock" >> %SCRIPT%
echo oLink.WindowStyle = 7 >> %SCRIPT%
echo oLink.IconLocation = "%~dp0MAGL.exe, 0" >> %SCRIPT%
echo oLink.Save >> %SCRIPT%

cscript /nologo %SCRIPT%
del %SCRIPT%

if exist "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\MAGL.lnk" (
    echo ✅ Startup shortcut created successfully!
    echo    Parameter: -tray (start in system tray only)
) else (
    echo ❌ Failed to create startup shortcut
    echo.
    pause
    exit /b
)

echo.
echo Starting MAGL in system tray...
start "" "%~dp0MAGL.exe" -tray

echo.
echo ╔══════════════════════════════════════════════╗
echo ║           INSTALLATION COMPLETE!            ║
echo ╚══════════════════════════════════════════════╝
echo.
echo ✅ MAGL has been installed successfully!
echo.
echo 📍 Features:
echo    • Auto-start with Windows directly to system tray
echo    • No window on startup - only tray icon
echo    • Protects microphone volume automatically
echo.
echo 🔧 To configure: Double-click system tray icon
echo 🗑️  To uninstall: Run UNINSTALL.bat
echo.
echo The program is now running in system tray...
echo.
pause