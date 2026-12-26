COMPOSE_CMD = docker compose -f ./srcs/docker-compose.yaml

up:
	$(COMPOSE_CMD) up

build:
	$(COMPOSE_CMD) build

down:
	$(COMPOSE_CMD) down

fclean:
	docker rmi -f $(shell docker images -q)
	docker builder prune -f

.PHONY: build down up fclean
