up-dev:
	docker compose -f ./docker/docker-compose.dev.yaml up -d

build-dev:
	docker compose -f ./docker/docker-compose.dev.yaml up --build -d

down-dev:
	docker compose -f ./docker/docker-compose.dev.yaml down

logs-dev:
	docker compose -f ./docker/docker-compose.dev.yaml logs -f

make-migrations-dev:
	docker compose -f ./docker/docker-compose.dev.yaml exec web python manage.py makemigrations
	
migrate-dev:
	docker compose -f ./docker/docker-compose.dev.yaml exec web python manage.py migrate

shell-dev:
	docker compose -f ./docker/docker-compose.dev.yaml exec web python manage.py shell