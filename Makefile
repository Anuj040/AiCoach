PYTHON := python3
UV     := $(HOME)/.local/bin/uv
VENV   := .venv/bin

# ── Setup ──────────────────────────────────────────────────────────────────────
.PHONY: install
install:
	$(UV) venv --python 3.12 && $(UV) pip install -e .

# ── Run ────────────────────────────────────────────────────────────────────────
.PHONY: run
run:
	$(VENV)/desktop-coach

.PHONY: run-macos
run-macos:
	$(VENV)/desktop-coach --notification macos

.PHONY: run-debug
run-debug:
	$(VENV)/desktop-coach --fps 1 --no-live-label

# ── Development ────────────────────────────────────────────────────────────────
.PHONY: lint
lint:
	$(UV) run ruff check src/

.PHONY: format
format:
	$(UV) run ruff format src/

.PHONY: typecheck
typecheck:
	$(UV) run mypy src/

.PHONY: help
help:
	desktop-coach --help
