# DELTA:Contracts - Linux setup

Config: `docker/env/.env.dev`  
Project name: `contracts`  
Port: `8080`

## Install

- install docker and make; the user must be in the `docker` group
- extract the install archive
- from the `docker` folder run: `make up`
- in the browser: http://localhost:8080

The first run pulls images from [GHCR](https://github.com/orgs/dela-soft/packages). You need internet; depending on the link this may take several minutes.

## Sign-in

- `admin` / `admin` - administrator
- `user` / `user` - user

## Start again

From the `docker` folder: `make up`.

## Update

From the `docker` folder: `make upd`.

## Stop

From the `docker` folder: `make down`.
