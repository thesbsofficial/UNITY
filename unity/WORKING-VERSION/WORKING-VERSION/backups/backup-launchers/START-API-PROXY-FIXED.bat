@echo off
title SBS Media Hub - API Proxy Server

echo ================================
echo  SBS Media Hub - API Proxy
echo ================================
echo.
echo Starting PowerShell API proxy server...
echo This will handle secure API requests to Cloudflare
echo.

REM Check if PowerShell is available
where powershell >nul 2>nul
if %errorlevel% neq 0 (
    echo ERROR: PowerShell not found!
    echo Please install PowerShell to run the API proxy.
    pause
    exit /b 1
)

echo Starting proxy server on port 3001...
echo You can change the port by editing this file.
echo.

REM Start the PowerShell proxy server
powershell.exe -ExecutionPolicy Bypass -File "api-server-fixed.ps1" -Port 8004

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Failed to start proxy server
    echo Check the error messages above for details.
    pause
)

echo.
echo Proxy server stopped.
pause