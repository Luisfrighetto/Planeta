.PHONY: up down run shell build

# Subir o sistema (docker-compose up)
up:
	docker-compose up -d
	@echo "✅ Sistema iniciado. Use 'make shell' para acessar o container."

# Desligar o sistema (docker-compose down)
down:
	docker-compose down
	@echo "✅ Sistema desligado."

# Rodar o arquivo wpp.py
run:
	docker-compose exec wpp python wpp.py

# Shell interativo (entry point)
shell:
	docker-compose exec wpp /bin/bash

# Build da imagem
build:
	docker-compose build

# Rebuild forçado
rebuild:
	docker-compose build --no-cache

# Ver logs
logs:
	docker-compose logs -f wpp

# Status dos containers
status:
	docker-compose ps
