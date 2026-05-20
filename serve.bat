@echo off
cd /d "D:\wdf\web\vibe-coding"

rem Load environment variables from .env
for /f "tokens=1,2 delims==" %%a in (.env) do set %%a=%%b

rem Find local IP for mobile testing
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr "IPv4" ^| findstr /V "192.168.56"') do set IP=%%a
set IP=%IP: =%

echo.
echo ============================================
echo   Local:  http://localhost:8080
echo   Mobile: http://%IP%:8080
echo   Press Ctrl+C to stop
echo ============================================
echo.

node server.js
pause
