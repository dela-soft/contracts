@echo off
setlocal DisableDelayedExpansion

set "DOCKER_DESKTOP_URL=https://www.docker.com/products/docker-desktop/"
set "DOCKER_DESKTOP_EXE=%ProgramFiles%\Docker\Docker\Docker Desktop.exe"

where docker >nul 2>&1
if errorlevel 1 goto docker_not_installed

docker info >nul 2>&1
if not errorlevel 1 exit /b 0

echo.
echo Docker is installed but not responding.
echo Start Docker Desktop and wait until it is Running.
echo.

if exist "%DOCKER_DESKTOP_EXE%" (
    set "RUN_DESKTOP=Y"
    set /p RUN_DESKTOP=Start Docker Desktop? [Y/n]:
    if /i not "%RUN_DESKTOP%"=="n" start "" "%DOCKER_DESKTOP_EXE%"
)

exit /b 1

:docker_not_installed
echo.
echo Docker is not installed or not in PATH.
echo Delta needs Docker Desktop for Windows:
echo   %DOCKER_DESKTOP_URL%
echo.

set "OPEN_DOWNLOAD=Y"
set /p OPEN_DOWNLOAD=Open the download page in a browser? [Y/n]:
if /i "%OPEN_DOWNLOAD%"=="n" exit /b 1

start "" "%DOCKER_DESKTOP_URL%"
exit /b 1
