DELTA:Contracts setup
Linux

Config: docker/env/.env.dev
Project name: contracts
Port: 8080

Install
- install docker and make; the user must be in the docker group
- from the docker folder run: make up
- in the browser: http://localhost:8080

The first run pulls images from https://github.com/orgs/dela-soft/packages
You need internet. Depending on the link this may take several minutes.

Sign-in
  admin / admin - administrator
  user / user - user

Start again
- from the docker folder: make up

Update
- from the docker folder: make upd

Stop
- from the docker folder: make down
