@echo off
chcp 65001 >nul
title CW04 - Final Fix
cd /d "%~dp0"
echo ====================================================
echo   CW04 - Final Fix: app.py + VS Code debug config
echo ====================================================
echo.

if not exist ".vscode" mkdir ".vscode"

> "app.py" echo from flask import Flask
>> "app.py" echo import re
>> "app.py" echo from datetime import datetime
>> "app.py" echo.
>> "app.py" echo app = Flask(__name__)
>> "app.py" echo.
>> "app.py" echo.
>> "app.py" echo @app.route("/")
>> "app.py" echo def index():
>> "app.py" echo     return "Hello, World!"
>> "app.py" echo.
>> "app.py" echo.
>> "app.py" echo @app.route("/hello/<name>")
>> "app.py" echo def hello_there(name):
>> "app.py" echo     now = datetime.now()
>> "app.py" echo     formatted_now = now.strftime("%%A, %%d %%B, %%Y at %%X")
>> "app.py" echo.
>> "app.py" echo     # Filter the name argument to letters only using regular expressions.
>> "app.py" echo     match_object = re.match("[a-zA-Z]+", name)
>> "app.py" echo     if match_object:
>> "app.py" echo         clean_name = match_object.group(0)
>> "app.py" echo     else:
>> "app.py" echo         clean_name = "Friend"
>> "app.py" echo.
>> "app.py" echo     content = "Hello there, " + clean_name + "! It's " + formatted_now
>> "app.py" echo     return content
>> "app.py" echo.
>> "app.py" echo.
>> "app.py" echo if __name__ == "__main__":
>> "app.py" echo     app.run(debug=True, use_reloader=False)

> ".vscode\launch.json" echo {
>> ".vscode\launch.json" echo     "version": "0.2.0",
>> ".vscode\launch.json" echo     "configurations": [
>> ".vscode\launch.json" echo         {
>> ".vscode\launch.json" echo             "name": "CW04 Debug",
>> ".vscode\launch.json" echo             "type": "debugpy",
>> ".vscode\launch.json" echo             "request": "launch",
>> ".vscode\launch.json" echo             "program": "${workspaceFolder}/app.py",
>> ".vscode\launch.json" echo             "cwd": "${workspaceFolder}",
>> ".vscode\launch.json" echo             "python": "${workspaceFolder}\\.venv\\Scripts\\python.exe",
>> ".vscode\launch.json" echo             "console": "integratedTerminal",
>> ".vscode\launch.json" echo             "justMyCode": true
>> ".vscode\launch.json" echo         }
>> ".vscode\launch.json" echo     ]
>> ".vscode\launch.json" echo }

echo Rewrote app.py and .vscode\launch.json
echo.
echo DONE. In VS Code:
echo   1. Reload window: Ctrl+Shift+P then type "Reload Window"
echo   2. Press F5, choose "CW04 Debug"
echo   3. Browser: http://127.0.0.1:5000/hello/VSCode
echo.
pause
