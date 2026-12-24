up:
	docker compose -f ./srcs/docker-compose.yaml up

build:
	docker compose -f ./srcs/docker-compose.yaml build

down:
	docker compose -f ./srcs/docker-compose.yaml down

fclean:
	docker rmi -f $(shell docker images -q)
	docker builder prune -f

.PHONY: build down up fclean
