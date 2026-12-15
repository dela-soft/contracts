COMPOSE := docker compose -f ./compose.yml --env-file ./env/.env.dev --env-file ./env/.env.containers

.PHONY: help upd up down pull logs config

.DEFAULT_GOAL := upd

help:
	@echo "make upd   - pull GHCR + db + migrate + app/docs/nginx"
	@echo "make down  - stop"
	@echo "make logs  - follow logs"
	@echo "make config"

upd:
	@$(COMPOSE) pull
	@$(COMPOSE) up -d contracts-db
	@$(COMPOSE) run --rm -T contracts-migrator
	@$(COMPOSE) up -d --no-deps contracts-app contracts-docs contracts-nginx

up:
	@$(COMPOSE) pull
	@$(COMPOSE) up

down:
	@$(COMPOSE) down

pull:
	@$(COMPOSE) pull

logs:
	@$(COMPOSE) logs -f --tail 100

config:
	@$(COMPOSE) config
