@echo off
call "%~dp0_compose-env.bat" pull
exit /b %errorlevel%
