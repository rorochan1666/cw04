@echo off
chcp 65001 >nul
title CW04 Flask Lab - One-Click Setup
cd /d "%~dp0"

echo ====================================================
echo   CW04 Flask Lab - One-Click Setup and Run
echo ====================================================
echo.

echo [Step 1/5] Detect Python launcher...
where py >nul 2>nul
if %errorlevel%==0 (
    set "PYCMD=py -3"
    echo   Using: py -3
) else (
    where python >nul 2>nul
    if %errorlevel%==0 (
        set "PYCMD=python"
        echo   Using: python
    ) else (
        echo   ERROR: Python not found. Install Python 3 and add to PATH.
        pause
        exit /b 1
    )
)

echo.
echo [Step 2/5] Create virtual environment (.venv)...
if exist ".venv\Scripts\python.exe" (
    echo   .venv already exists, skipping.
) else (
    %PYCMD% -m venv .venv
    if errorlevel 1 (
        echo   ERROR: failed to create venv.
        pause
        exit /b 1
    )
    echo   Created .venv
)

echo.
echo [Step 3/5] Upgrade pip...
".venv\Scripts\python.exe" -m pip install --upgrade pip

echo.
echo [Step 4/5] Install Flask from requirements.txt...
".venv\Scripts\pip.exe" install -r requirements.txt

echo.
echo [Step 5/5] Start Flask server...
echo.
echo   Open these addresses in your browser:
echo     http://127.0.0.1:5000/
echo     http://127.0.0.1:5000/hello/VSCode
echo.
echo   Press CTRL+C to stop the server.
echo.
start "" "http://127.0.0.1:5000/"
".venv\Scripts\python.exe" -m flask run

pause
