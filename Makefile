COMPOSE_CMD := docker compose -f ./srcs/docker-compose.yaml
SERVICE ?= mariadb

.DEFAULT_GOAL := build

create-dir:
	mkdir -p ~/data/mariadb
	mkdir -p ~/data/wordpress

up: create-dir
	$(COMPOSE_CMD) up -d --build

build: create-dir
	$(COMPOSE_CMD) build

down:
	$(COMPOSE_CMD) down -v

build-service: create-dir
	$(COMPOSE_CMD) build $(SERVICE)

up-service: create-dir
	$(COMPOSE_CMD) up -d --build $(SERVICE)

log-service:
	$(COMPOSE_CMD) logs $(SERVICE)

ps:
	$(COMPOSE_CMD) ps

fclean:
	docker rmi -f $(shell docker images -q)
	sudo rm -rf ~/data/

re: down fclean build

.PHONY: build down up fclean build-service up-service ps create-dir re
