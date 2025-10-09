.PHONY: build down install shell tests up

APP_NAME=app

build:
	docker-compose build

down:
	docker-compose down

install:
	docker-compose build && docker-compose up -d

shell:
	docker-compose exec app sh

tests:
	docker-compose exec $(APP_NAME) vendor/bin/phpunit tests --colors=always --testdox

up:
	docker-compose up -d
