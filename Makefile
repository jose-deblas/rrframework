.PHONY: build down install up

build:
	docker-compose build

down:
	docker-compose down

install:
	docker-compose build && docker-compose up -d

up:
	docker-compose up -d

shell:
	docker-compose exec app sh