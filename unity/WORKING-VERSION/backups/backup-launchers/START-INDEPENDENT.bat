@echo off
title SBS Media Hub - FINAL INDEPENDENT VERSION
color 0A
echo.
echo  ████████╗ ███████╗ ██████╗  ███████╗
echo  ██╔════╝ ██╔════╝ ██╔══██╗ ██╔════╝
echo  ███████╗ ███████╗ ██████╔╝ ███████╗
echo  ╚════██║ ╚════██║ ██╔══██╗ ╚════██║
echo  ████████║ ███████║ ██████╔╝ ███████║
echo  ╚═══════╝ ╚══════╝ ╚═════╝  ╚══════╝
echo.
echo  🎮 SBS MEDIA HUB - FINAL STANDALONE VERSION
echo  ═══════════════════════════════════════════
echo.
echo  ✅ This folder contains EVERYTHING needed!
echo  📁 No external files required
echo  🚀 Starting independent server...
echo  🌐 Opening in Brave browser...
echo.
echo  ⚠️  KEEP THIS WINDOW OPEN while using the Media Hub
echo  🛑 Close this window to stop the server
echo.
pause

echo  🧹 Cleaning up port 3000...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3000 "') do (
    taskkill /PID %%a /F >nul 2>&1
)

echo  📡 Starting PowerShell HTTP server...
powershell -Command "Add-Type -AssemblyName System.Web; $listener = New-Object System.Net.HttpListener; $listener.Prefixes.Add('http://localhost:3000/'); $listener.Start(); Write-Host ' 🟢 INDEPENDENT SERVER RUNNING on localhost:3000' -ForegroundColor Green; Write-Host ' 🚀 Opening SBS Media Hub...' -ForegroundColor Yellow; Start-Process 'C:\Program Files\BraveSoftware\Brave-Browser\Application\brave.exe' -ArgumentList '--disable-web-security --disable-features=VizDisplayCompositor --user-data-dir=C:\temp\brave-dev-final http://localhost:3000/sbs-media-hub-FINAL.html'; while ($listener.IsListening) { $context = $listener.GetContext(); $response = $context.Response; $request = $context.Request; $path = $request.Url.LocalPath.TrimStart('/'); if ($path -eq '') { $path = 'sbs-media-hub-FINAL.html' }; $fullPath = Join-Path (Get-Location) $path; if (Test-Path $fullPath) { $content = Get-Content $fullPath -Raw -Encoding UTF8; $response.Headers.Add('Access-Control-Allow-Origin', '*'); $response.Headers.Add('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS'); $response.Headers.Add('Access-Control-Allow-Headers', '*'); $response.ContentType = if ($path -like '*.html') { 'text/html; charset=utf-8' } elseif ($path -like '*.js') { 'application/javascript' } elseif ($path -like '*.css') { 'text/css' } else { 'text/plain' }; $buffer = [System.Text.Encoding]::UTF8.GetBytes($content); $response.ContentLength64 = $buffer.Length; $response.OutputStream.Write($buffer, 0, $buffer.Length); } else { $response.StatusCode = 404; }; $response.Close(); }"

echo.
echo  🛑 Server stopped. SBS Media Hub is now offline.
echo  📝 Thank you for using the FINAL INDEPENDENT VERSION!
pause