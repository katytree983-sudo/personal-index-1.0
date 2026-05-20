@echo off
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr "IPv4" ^| findstr /V "192.168.56"') do set IP=%%a
set IP=%IP: =%
echo http://%IP%:8080
