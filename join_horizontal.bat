@echo off
setlocal

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0join_images.ps1" horizontal %*
set "EXITCODE=%ERRORLEVEL%"

if not "%EXITCODE%"=="0" pause
exit /b %EXITCODE%
