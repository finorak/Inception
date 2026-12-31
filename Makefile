COMPOSE_CMD := docker compose -f ./srcs/docker-compose.yaml
SERVICE ?= mariadb

.DEFAULT_GOAL := up

create-dir:
	mkdir -p ~/data/mariadb
	mkdir -p ~/data/wordpress
	mkdir -p ~/data/resume
	mkdir -p ~/data/backup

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
	$(COMPOSE_CMD) down --rmi all
	sudo rm -rf ~/data/

ps:
	docker ps

stats:
	$(COMPOSE_CMD) stats

re: fclean up

.PHONY: build down up fclean build-service up-service ps create-dir re ps stats
