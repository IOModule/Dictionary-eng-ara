@echo off
setlocal

set "SCRIPT_DIR=%~dp0"

py -3 "%SCRIPT_DIR%mean.py" %*
if not errorlevel 1 exit /b 0

python "%SCRIPT_DIR%mean.py" %*
