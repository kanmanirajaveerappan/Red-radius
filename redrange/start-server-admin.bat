@echo off
REM Red Radius Server - Admin Version
REM This batch file runs the server with administrator privileges

echo.
echo ========================================
echo   RED RADIUS SERVER (Admin)
echo ========================================
echo.

REM Request admin privileges
powershell -Command "Start-Process powershell -ArgumentList '-NoProfile -ExecutionPolicy Bypass -File \"%~dp0server.ps1\"' -Verb RunAs"

pause
