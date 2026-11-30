@echo off
rem Start the uyam web apps. One launcher for everything:
rem   run-app.bat          main app (port 8501) + gold-labeling site (port 8502)
rem   run-app.bat main     main app only
rem   run-app.bat label    labeling site only (Gold labeling, Progress notes, EDA, False positives)
rem Each app runs in its own minimized window titled "Uyam - ..."; close that window to stop it.
rem Logs: data\.app-main.log and data\.app-label.log.
rem The apps bind to this machine's Tailscale IP when Tailscale is running, so every device on
rem the tailnet can open them; otherwise they serve on localhost only.
rem A port already in use is freed first (no /T: annotation jobs the app started must survive).
setlocal EnableDelayedExpansion
title Uyam - launcher
cd /d "%~dp0"

set "WHICH=%~1"
if "%WHICH%"=="" set "WHICH=all"
if /I not "%WHICH%"=="all" if /I not "%WHICH%"=="main" if /I not "%WHICH%"=="label" (
    echo Unknown option "%WHICH%". Use: run-app.bat [all^|main^|label]
    exit /b 2
)

rem Prefer the project venv when present, otherwise use the system Python.
set "PY=python"
if exist ".venv\Scripts\python.exe" set "PY=.venv\Scripts\python.exe"
rem Reddit text is full of emoji; keep output UTF-8 safe.
set "PYTHONIOENCODING=utf-8"
set "PYTHONUNBUFFERED=1"

"%PY%" -c "import streamlit" >nul 2>&1
if errorlevel 1 (
    echo Streamlit is not installed for %PY%. Try: pip install -e .[annotate]
    exit /b 1
)
if not exist "data" mkdir "data"

rem This machine's Tailscale IPv4 (first line of `tailscale ip -4`).
set "ADDR=localhost"
for /f "usebackq delims=" %%i in (`tailscale ip -4 2^>nul`) do (
    if not defined TSIP set "TSIP=%%i"
)
if defined TSIP set "ADDR=%TSIP%"

if /I "%WHICH%"=="all" (
    call :launch main 8501 src\uyam\app.py "Uyam - Main app"
    call :launch label 8502 src\uyam\label_app.py "Uyam - Gold labeling"
)
if /I "%WHICH%"=="main" call :launch main 8501 src\uyam\app.py "Uyam - Main app"
if /I "%WHICH%"=="label" call :launch label 8502 src\uyam\label_app.py "Uyam - Gold labeling"

echo.
if defined TSIP (echo Open from any tailnet device:) else (echo Tailscale not detected; this machine only:)
if /I not "%WHICH%"=="label" echo   main app      http://%ADDR%:8501
if /I not "%WHICH%"=="main" echo   labeling site http://%ADDR%:8502
endlocal
exit /b 0

rem ---------------------------------------------------------------------------
rem :launch NAME PORT SCRIPT TITLE - free the port, start the app minimized,
rem wait until it listens (up to ~30 s), and report.
:launch
set "NAME=%~1"
set "PORT=%~2"
set "KILLED="
for /f "tokens=5" %%P in ('netstat -ano 2^>nul ^| findstr /C:":%PORT% " ^| findstr /C:"LISTENING"') do (
    if not "%%P"=="0" if not "%%P"=="" (
        echo Port %PORT% in use by PID %%P - ending it.
        taskkill /F /PID %%P >nul 2>&1
        set "KILLED=1"
    )
)
rem A short pause without `timeout`, which fails when there is no console input.
if defined KILLED ping -n 3 127.0.0.1 >nul

start "%~4" /min cmd /c ""%PY%" -m streamlit run %~3 --server.address %ADDR% --server.port %PORT% --server.headless true > "data\.app-%NAME%.log" 2>&1"

set "UP="
for /l %%N in (1,1,15) do (
    if not defined UP (
        ping -n 3 127.0.0.1 >nul
        netstat -ano 2>nul | findstr /C:":%PORT% " | findstr /C:"LISTENING" >nul && set "UP=1"
    )
)
if defined UP (
    echo %~4 is up on port %PORT%.
) else (
    echo %~4 did not start on port %PORT% within 30 s. See data\.app-%NAME%.log
)
exit /b 0
