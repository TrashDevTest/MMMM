@echo off
chcp 65001 >nul
title MAGL v2.1.0 - Installer

echo.
echo ===============================================
echo            MAGL v2.1.0 - Install
echo      Mic Auto Gain Lock - Автофиксатор громкости
echo ===============================================
echo.

echo Checking for administrator privileges...
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo ERROR: Please run as Administrator!
    echo.
    pause
    goto :eof
)

echo Administrator privileges confirmed.
echo.

cd /d "%~dp0"
echo Current directory: %CD%
echo.

echo Searching for MAGL.exe...
if not exist "%~dp0MAGL.exe" (
    echo.
    echo ERROR: MAGL.exe not found in the current directory!
    echo.
    pause
    goto :eof
)

echo MAGL.exe found.
echo.

echo Creating startup shortcut with -tray parameter...
set SCRIPT="%TEMP%\%RANDOM%.vbs"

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
    echo Startup shortcut created successfully!
    echo    Parameter: -tray (starts in system tray)
) else (
    echo.
    echo Failed to create startup shortcut.
    echo.
    pause
    goto :eof
)

echo.
echo ===============================================
echo            INSTALLATION COMPLETE!
echo ===============================================
echo.
echo MAGL has been successfully installed!
echo.
echo Features:
echo    - Auto-starts with Windows in the system tray
echo    - No window on startup
echo    - Automatically protects microphone volume
echo.
echo To configure: Double-click the system tray icon
echo To uninstall: Run UNINSTALL.bat
echo.

set /p "run_now=Press "Y" to run the program now. // Нажмите "Y", чтобы запустить программу сейчас. (Y/N): "
if /i "%run_now%"=="Y" (
    echo.
    echo Starting MAGL in system tray...
    start "" "%~dp0MAGL.exe" -tray
    echo MAGL is now running in the system tray.
)

echo.
pause

:eof
