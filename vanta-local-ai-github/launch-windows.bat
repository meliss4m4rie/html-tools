@echo off
title Local Browser AI
cd /d "%~dp0"
echo ============================================
echo   Local Browser AI - starting up
echo ============================================
echo.

rem Find Python (python or the py launcher)
set "PY="
where py >nul 2>&1 && set "PY=py -3"
if not defined PY (python --version >nul 2>&1 && set "PY=python")
if not defined PY (
  echo Python isn't installed. Get it free at https://www.python.org/downloads/
  echo Tick "Add python.exe to PATH" during install, then run this again.
  start "" https://www.python.org/downloads/
  pause
  exit /b 1
)

rem Start Ollama if it's installed but not running
where ollama >nul 2>&1
if %errorlevel%==0 (
  tasklist /fi "imagename eq ollama.exe" | find /i "ollama.exe" >nul || start "" /min ollama serve
) else (
  echo Ollama isn't installed, so only the Browser WebGPU engine will work.
  echo Get Ollama free at https://ollama.com/download
  echo.
)

echo Opening http://localhost:8080/ ...
start "" /min cmd /c "%PY% -m http.server 8080"
timeout /t 2 /nobreak >nul
start "" http://localhost:8080/
echo.
echo Running. Close the minimized server window to stop it.
timeout /t 5 >nul
