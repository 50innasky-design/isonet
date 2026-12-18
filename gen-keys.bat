@echo off
cd /d "%~dp0"
title generate keys
node admin.js create 3 > keys.txt 2>&1
type keys.txt
echo.
echo (Keys were also saved to keys.txt in this folder.)
pause
