@echo off
title SBS Media Hub - CORS-Free Server (FINAL VERSION)
color 0A
echo.
echo  ████████╗ ███████╗ ██████╗  ███████╗
echo  ██╔════╝ ██╔════╝ ██╔══██╗ ██╔════╝
echo  ███████╗ ███████╗ ██████╔╝ ███████╗
echo  ╚════██║ ╚════██║ ██╔══██╗ ╚════██║
echo  ████████║ ███████║ ██████╔╝ ███████║
echo  ╚═══════╝ ╚══════╝ ╚═════╝  ╚══════╝
echo.
echo  🎮 SBS MEDIA HUB - FINAL INDEPENDENT VERSION
echo  ═══════════════════════════════════════════
echo.
echo  🚀 Starting local server on port 3000...
echo  🌐 Opening Media Hub in Brave browser...
echo  ✅ CORS issues automatically fixed!
echo.
echo  ⚠️  KEEP THIS WINDOW OPEN while using the Media Hub
echo  🛑 Close this window to stop the server
echo.
pause

REM Kill any existing processes on port 3000
echo  🧹 Cleaning up port 3000...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3000 "') do (
    taskkill /PID %%a /F >nul 2>&1
)

REM Start server and browser
echo  📡 Starting server...
powershell -Command "Add-Type -AssemblyName System.Web; $listener = New-Object System.Net.HttpListener; $listener.Prefixes.Add('http://localhost:3000/'); $listener.Start(); Write-Host ' 🟢 CORS-Free Server running on http://localhost:3000' -ForegroundColor Green; Write-Host ' 🚀 Opening Media Hub...' -ForegroundColor Yellow; Start-Process 'C:\Program Files\BraveSoftware\Brave-Browser\Application\brave.exe' -ArgumentList '--disable-web-security --disable-features=VizDisplayCompositor --user-data-dir=C:\temp\brave-dev http://localhost:3000/sbs-media-hub-FINAL.html'; while ($listener.IsListening) { $context = $listener.GetContext(); $response = $context.Response; $request = $context.Request; $path = $request.Url.LocalPath.TrimStart('/'); if ($path -eq '') { $path = 'sbs-media-hub-FINAL.html' }; $fullPath = Join-Path (Get-Location) $path; if (Test-Path $fullPath) { $content = Get-Content $fullPath -Raw -Encoding UTF8; $response.Headers.Add('Access-Control-Allow-Origin', '*'); $response.Headers.Add('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS'); $response.Headers.Add('Access-Control-Allow-Headers', '*'); $response.ContentType = if ($path -like '*.html') { 'text/html; charset=utf-8' } elseif ($path -like '*.js') { 'application/javascript' } elseif ($path -like '*.css') { 'text/css' } else { 'text/plain' }; $buffer = [System.Text.Encoding]::UTF8.GetBytes($content); $response.ContentLength64 = $buffer.Length; $response.OutputStream.Write($buffer, 0, $buffer.Length); } else { $response.StatusCode = 404; }; $response.Close(); }"

echo.
echo  🛑 Server stopped. Thank you for using SBS Media Hub!
pause