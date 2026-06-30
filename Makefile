include .env

CONTAINER_NAME := quoteqollector_rdb

.PHONY: postgres_container
postgres_container:
	- docker run -d --name ${CONTAINER_NAME} -p ${POSTGRES_PORT}:${POSTGRES_PORT} -e POSTGRES_USER=${POSTGRES_USER} -e POSTGRES_PASSWORD=${POSTGRES_PASSWORD} postgres:14-alpine

.PHONY: postgres_createdb
postgres_createdb:
	- docker exec -it ${POSTGRES_DB} createdb --username=${POSTGRES_USER} ${POSTGRES_DB}

.PHONY: postgres_migrateinit
postgres_migrateinit:
	- migrate create -ext sql -dir internal/postgres/migrations -seq init_schema

.PHONY: postgres_migrateup
postgres_migrateup:
	- migrate -path internal/postgres/migrations/ -database "postgresql://${POSTGRES_USER}:${POSTGRES_PASSWORD}@${POSTGRES_HOST}:${POSTGRES_PORT}/${POSTGRES_DB}?sslmode=disable" -verbose up

.PHONY: postgres_migratedown
postgres_migratedown:
	- migrate -path internal/postgres/migrations/ -database "postgresql://${POSTGRES_USER}:${POSTGRES_PASSWORD}@${POSTGRES_HOST}:${POSTGRES_PORT}/${POSTGRES_DB}?sslmode=disable" -verbose down

.PHONY: postgres_stop
postgres_stop:
	- docker stop ${CONTAINER_NAME}

.PHONY: postgres_clean
postgres_clean:
	- docker stop ${CONTAINER_NAME} && docker rm -v ${CONTAINER_NAME}

.PHONY: postgres_genqueries
postgres_genqueries:
	- sqlc generate -f ./internal/postgres/sqlc.yaml

.PHONY: main_build
main_build:
	- docker build -t gathergo_backend:latest . -f ./docker/main/Dockerfile

.PHONY: main_run
main_run:
	@echo "Starting gathergo_backend Docker container with env file: $(ENV_FILE)"
	@if [ -z "$(ENV_FILE)" ]; then echo "Please specify ENV_FILE, e.g., 'make run ENV_FILE=./.env'"; exit 1; fi
	@docker run --name gathergo_backend -p 8080:8080 --env-file $(ENV_FILE) \
	gathergo_backend:latest

.PHONY: main_clean
main_clean: 
	- docker stop gathergo_backend && docker rm -v gathergo_backend
