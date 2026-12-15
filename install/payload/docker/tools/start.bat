@echo off
setlocal EnableExtensions DisableDelayedExpansion

set "HTTP_PORT=5085"
for /f "usebackq eol=# tokens=1,* delims==" %%i in ("%~dp0..\env\.env.dev") do (
    if /i "%%i"=="http_port" for /f "tokens=*" %%a in ("%%j") do set "HTTP_PORT=%%a"
)

call "%~dp0_compose-env.bat" pull
if errorlevel 1 exit /b 1

call "%~dp0_compose-env.bat" up -d contracts-db
if errorlevel 1 exit /b 1

call "%~dp0_compose-env.bat" run --rm -T contracts-migrator
if errorlevel 1 exit /b 1

call "%~dp0_compose-env.bat" up -d --no-deps contracts-app contracts-docs contracts-nginx
if errorlevel 1 exit /b 1

echo Opening http://localhost:%HTTP_PORT%
start "" "http://localhost:%HTTP_PORT%"
