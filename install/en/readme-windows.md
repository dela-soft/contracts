# DELTA:Contracts - Windows setup

Config: `docker\env\.env.dev`  
Project name: `contracts`  
Port: `8080`

## Install

- install and start [Docker Desktop](https://docs.docker.com/desktop/setup/install/windows-install/)
- extract the install archive
- run `start.bat`
- wait until setup finishes
- the app opens in the browser: http://localhost:8080

The first run pulls images from [GHCR](https://github.com/orgs/dela-soft/packages). You need internet; depending on the link this may take several minutes.

## Sign-in

- `admin` / `admin` - administrator
- `user` / `user` - user

## Start again

Start Docker Desktop, then run `start.bat`.

## Update

Start Docker Desktop, then `update.bat` (pulls images), then `start.bat`.

## Stop

`stop.bat`
