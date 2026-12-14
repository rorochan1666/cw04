@echo off
chcp 65001 >nul
title CW04 - Setup VS Code Debug Config
cd /d "%~dp0"
echo ====================================================
echo   CW04 - Setup VS Code Debugging
echo ====================================================
echo.

if not exist ".vscode" mkdir ".vscode"

> ".vscode\launch.json" echo {
>> ".vscode\launch.json" echo     "version": "0.2.0",
>> ".vscode\launch.json" echo     "configurations": [
>> ".vscode\launch.json" echo         {
>> ".vscode\launch.json" echo             "name": "Python Flask CW04",
>> ".vscode\launch.json" echo             "type": "debugpy",
>> ".vscode\launch.json" echo             "request": "launch",
>> ".vscode\launch.json" echo             "module": "flask",
>> ".vscode\launch.json" echo             "cwd": "${workspaceFolder}",
>> ".vscode\launch.json" echo             "python": "${workspaceFolder}\\.venv\\Scripts\\python.exe",
>> ".vscode\launch.json" echo             "env": {
>> ".vscode\launch.json" echo                 "FLASK_APP": "app.py",
>> ".vscode\launch.json" echo                 "FLASK_DEBUG": "1"
>> ".vscode\launch.json" echo             },
>> ".vscode\launch.json" echo             "args": [
>> ".vscode\launch.json" echo                 "run",
>> ".vscode\launch.json" echo                 "--no-debugger",
>> ".vscode\launch.json" echo                 "--no-reload"
>> ".vscode\launch.json" echo             ],
>> ".vscode\launch.json" echo             "jinja": true,
>> ".vscode\launch.json" echo             "justMyCode": true
>> ".vscode\launch.json" echo         }
>> ".vscode\launch.json" echo     ]
>> ".vscode\launch.json" echo }

echo Created .vscode\launch.json
echo.
echo DONE. Now in VS Code:
echo   1. Press F5, choose "Python Flask CW04"
echo   2. Browser: http://127.0.0.1:5000/hello/VSCode
echo.
pause
