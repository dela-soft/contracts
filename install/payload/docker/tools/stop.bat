@echo off
call "%~dp0_compose-env.bat" down
exit /b %errorlevel%
