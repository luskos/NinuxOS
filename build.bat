@echo off
rem build.bat - double-click: builds disk.img from this folder (tools\build_disk.py), no terminal needed.
rem Then write disk.img to the stick with Puffus.exe as usual.
cd /d "%~dp0"
set "PY="
if exist "C:\msys64\mingw64\bin\python.exe" set "PY=C:\msys64\mingw64\bin\python.exe"
if not defined PY if exist "C:\msys64\ucrt64\bin\python.exe" set "PY=C:\msys64\ucrt64\bin\python.exe"
if not defined PY where python >nul 2>&1 && set "PY=python"
if not defined PY (
  echo Python was not found - it is installed with MSYS2: pacman -S mingw-w64-x86_64-python
  pause
  exit /b 1
)
echo Building NinuxOS ...
"%PY%" tools\texts.py
"%PY%" tools\build_disk.py > build\work\build.log 2>&1
if errorlevel 1 (
  echo.
  echo THE BUILD STOPPED - the end of build\work\build.log:
  powershell -NoProfile -Command "Get-Content build\work\build.log -Tail 15"
) else (
  echo.
  echo Built: disk.img - write it to the stick with Puffus.exe
)
pause
