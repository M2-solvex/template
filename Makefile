PY ?= python3.12
UV ?= uv
VENV ?= .venv

.PHONY: help install up down db-migrate check test lint typecheck clean

help:
	@echo "Targets:"
	@echo "  install     Create venv and install package + dev deps (uv)"
	@echo "  up          docker compose up -d"
	@echo "  down        docker compose down"
	@echo "  db-migrate  Apply database migrations"
	@echo "  check       lint + typecheck + test"
	@echo "  test        Run pytest"
	@echo "  lint        Run ruff"
	@echo "  typecheck   Run mypy"
	@echo "  clean       Remove caches"

install:
	$(UV) venv $(VENV) --python $(PY) || $(PY) -m venv $(VENV)
	$(UV) pip install --python $(VENV)/bin/python -e ".[dev]" || \
		$(VENV)/bin/pip install -e ".[dev]"

up:
	docker compose up -d

down:
	docker compose down

db-migrate:
	@echo "TODO: wire alembic or chosen migration tool here"

test:
	$(VENV)/bin/pytest -q

lint:
	$(VENV)/bin/ruff check src tests

typecheck:
	$(VENV)/bin/mypy src

check: lint typecheck test

clean:
	rm -rf .pytest_cache .mypy_cache .ruff_cache
	find . -name __pycache__ -type d -exec rm -rf {} +
