@echo off
cd /d "%~dp0"
title sonet license server
set ADMIN_TOKEN=sonet-admin-local
set OWNER_PASSWORD=owner-local-pass
set PORT=8790
echo Starting the /!sonet license server on port 8790...
echo Owner panel password (change before selling): owner-local-pass
echo Leave this window open while testing. Close it to stop the server.
node index.js
pause
