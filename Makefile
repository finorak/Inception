COMPOSE_CMD := docker compose -f ./srcs/docker-compose.yaml
SERVICE ?=

up:
	$(COMPOSE_CMD) up

build:
	$(COMPOSE_CMD) build

down:
	$(COMPOSE_CMD) down

build-service:
	$(COMPOSE_CMD) build $(SERVICE)

up-service:
	$(COMPOSE_CMD) up $(SERVICE)

log-service:
	$(COMPOSE_CMD) logs $(SERVICE)

fclean:
	docker rmi -f $(shell docker images -q)
	docker builder prune -f

.PHONY: build down up fclean build-service up-service
