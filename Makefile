.PHONY: setup dev test lint format build docs doctor

setup:
	python -m pip install -e ".[dev,exchange]"
	cd dashboard && npm ci

dev:
	docker compose up --build

test:
	python -m pytest -q
	cd dashboard && npm test

lint:
	ruff check .
	cd dashboard && npx tsc --noEmit

format:
	ruff format .

build:
	cd dashboard && npm run build

docs:
	python scripts/check_no_hardcoded.py

doctor:
	python --version
	node --version
	npm --version
	docker compose version
