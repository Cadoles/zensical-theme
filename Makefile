PYTHON ?= python3
ZENSICAL ?= zensical

.DEFAULT_GOAL := help

.PHONY: help fmt lint test build serve clean

help: ## List the available targets
	@grep -hE '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  %-8s %s\n", $$1, $$2}'

fmt: ## Nothing to format yet
	@echo "No formatter configured."

lint: ## Check that the theme configuration files parse
	$(PYTHON) -c "import tomllib, yaml; tomllib.load(open('pyproject.toml', 'rb')); yaml.safe_load(open('src/zensical_theme_cadoles/mkdocs_theme.yml'))"

test: ## Build the smoke-test site with the installed theme and check it
	$(ZENSICAL) build --clean --strict --config-file tests/site/zensical.toml
	$(PYTHON) tests/check_site.py tests/site/site

build: ## Build the wheel into dist/
	$(PYTHON) -m pip wheel --no-deps --wheel-dir dist .

serve: ## Preview the smoke-test site with live reload
	$(ZENSICAL) serve --config-file tests/site/zensical.toml

clean: ## Remove build outputs
	rm -rf build dist tests/site/site src/*.egg-info
