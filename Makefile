.PHONY: up down restart logs build clean

# Start all services
up:
	docker-compose up -d

# Stop all services
down:
	docker-compose down

# Restart all services
restart:
	docker-compose restart

# View logs
logs:
	docker-compose logs -f

# Build all services
build:
	docker-compose build

# Clean everything (including volumes)
clean:
	docker-compose down -v
	docker system prune -f

# Rebuild and start
rebuild:
	docker-compose build --no-cache
	docker-compose up -d

# View specific service logs
logs-backend:
	docker-compose logs -f backend

logs-frontend:
	docker-compose logs -f frontend

logs-nginx:
	docker-compose logs -f nginx

logs-db:
	docker-compose logs -f mongodb postgres redis

# Check service status
status:
	docker-compose ps


