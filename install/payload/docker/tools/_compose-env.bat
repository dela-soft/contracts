@echo off
setlocal DisableDelayedExpansion

cd /d "%~dp0.."
call "%~dp0_check-docker.bat"
if errorlevel 1 exit /b 1

docker compose version >nul 2>&1
if errorlevel 1 (set "COMPOSE=docker-compose") else (set "COMPOSE=docker compose")

%COMPOSE% -f compose.yml ^
  --env-file env\.env.dev ^
  --env-file env\.env.containers ^
  %*

exit /b %errorlevel%
