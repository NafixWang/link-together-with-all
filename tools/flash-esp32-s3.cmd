@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0flash-esp32-s3.ps1" %*
exit /b %errorlevel%
