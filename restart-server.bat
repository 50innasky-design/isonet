@echo off
cd /d "%~dp0"
title sonet server restart
echo Stopping any running servers...
taskkill /f /im node.exe >nul 2>&1
timeout /t 3 >nul
set ADMIN_TOKEN=sonet-admin-local
set OWNER_PASSWORD=owner-local-pass
set PORT=8790
echo /!sonet license server (re)started on port 8790.
node index.js
pause
