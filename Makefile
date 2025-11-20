# Variables
EXEC_APP=docker compose exec app
EXEC_NODE=docker compose exec node

# Inicializar proyecto
init:
	docker compose up -d --build
	$(EXEC_APP) php artisan key:generate

# Migraciones
migrate:
	$(EXEC_APP) php artisan migrate

migrate-fresh:
	$(EXEC_APP) php artisan migrate:fresh --seed

# Ejecutar artisan
artisan:
	$(EXEC_APP) php artisan $(cmd)

# Ejecutar composer
composer:
	$(EXEC_APP) composer $(cmd)

# Ejecutar npm (frontend)
npm:
	$(EXEC_NODE) npm $(cmd)

# Iniciar contenedores
up:
	docker compose up -d

# Limpiar contenedores y volúmenes
down:
	docker compose down -v

# Reconstruir
rebuild:
	docker compose build --no-cache

# Ver logs
logs:
	docker compose logs -f
