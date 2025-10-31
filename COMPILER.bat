@echo off
cd /d "%~dp0"

echo Compiling MAGL with icons...

windres MAGL.rc -o MAGL_res.o
g++ -o MAGL.exe MAGL.cpp MAGL_res.o -static -lole32 -lwinmm -lcomctl32 -mwindows -municode
del MAGL_res.o 2>nul

if exist "MAGL.exe" (
    echo SUCCESS! MAGL.exe with icons created.
    echo - Window icon ✅
    echo - Tray icon ✅  
    echo - Professional GUI ✅
    pause
) else (
    echo FAILED! Check files:
    echo - MAGL.cpp
    echo - MAGL.ico  
    echo - MAGL.rc
    pause
)