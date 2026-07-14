@echo off
setlocal enabledelayedexpansion

REM Check if running as admin
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo Requesting Administrator Privileges...
    echo.
    REM Re-run this batch file as admin
    powershell -Command "Start-Process cmd -ArgumentList '/c %~s0' -Verb RunAs"
    exit /b
)

REM If we get here, we have admin privileges
cd /d "%~dp0"

echo.
echo ==========================================
echo   RED RADIUS SERVER
echo ==========================================
echo.
echo Getting IP Address...
echo.

for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /C:"IPv4"') do (
    set "IP=%%a"
    set "IP=!IP:~1!"
    goto ipfound
)

:ipfound
if defined IP (
    echo Your IP Address: !IP!
    echo.
    echo Server will be accessible at:
    echo   http://!IP!:8000
    echo   http://!IP!:8000/share.html
    echo.
) else (
    echo Could not determine IP address
    echo Using localhost...
    echo.
    echo Server will be accessible at:
    echo   http://localhost:8000
    echo   http://localhost:8000/share.html
    echo.
)

echo Starting server with administrator privileges...
echo.

REM Start the PowerShell server as admin
powershell -ExecutionPolicy Bypass -File "%~dp0server.ps1"

pause
