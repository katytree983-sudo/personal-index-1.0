@echo off
rem Check if server is already running on port 8080
netstat -ano | findstr ":8080.*LISTENING" >nul
if %errorlevel% equ 0 exit /b 0

cd /d "D:\wdf\web\vibe-coding"
for /f "tokens=1,2 delims==" %%a in (.env) do set %%a=%%b
start "" /b node server.js
