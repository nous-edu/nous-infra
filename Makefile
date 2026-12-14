# Atajos del entorno local de Nous. Escribe "make" o "make help" para ver la lista.
# Requiere los repos clonados uno al lado del otro (ver nous-docs/08-entorno-local.md).

SHELL := /bin/bash
COMPOSE := docker compose
REPOS := nous-docs nous-api-core nous-web nous-notifications nous-recommender

.DEFAULT_GOAL := help
.PHONY: help env clonar up todo down ps logs logs-api psql reset

help: ## Muestra esta ayuda
	@grep -E '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  make %-10s %s\n", $$1, $$2}'

env: ## Crea .env a partir de .env.example (si no existe)
	@test -f .env && echo ".env ya existe, no se toca" || (cp .env.example .env && echo ".env creado: pide los valores reales en el canal privado del equipo")

clonar: ## Clona los repos que falten al lado de nous-infra
	@for r in $(REPOS); do test -d ../$$r && echo "ya existe ../$$r" || gh repo clone nous-edu/$$r ../$$r; done

up: env ## Levanta solo PostgreSQL y Azurite (lo normal mientras programas)
	$(COMPOSE) up -d postgres azurite

todo: env ## Levanta todo el sistema (los 4 servicios + dependencias)
	$(COMPOSE) --profile all up -d --build

down: ## Detiene todo sin borrar datos
	$(COMPOSE) --profile all down

ps: ## Muestra qué contenedores están corriendo
	$(COMPOSE) --profile all ps

logs: ## Sigue los logs de todos los servicios
	$(COMPOSE) --profile all logs -f --tail=200

logs-api: ## Sigue los logs solo de nous-api-core
	$(COMPOSE) logs -f --tail=200 api-core

psql: ## Abre una consola SQL en la base local
	$(COMPOSE) exec postgres sh -c 'psql -U "$$POSTGRES_USER" -d "$$POSTGRES_DB"'

reset: ## BORRA la base local y vuelve a crearla (pide confirmación)
	@read -p "Esto borra TODOS los datos locales. Escribe si para continuar: " r; [ "$$r" = "si" ] || (echo "Cancelado"; exit 1)
	$(COMPOSE) --profile all down -v --remove-orphans
	$(COMPOSE) up -d postgres azurite
