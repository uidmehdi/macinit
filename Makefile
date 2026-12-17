.PHONY: lint test test-shell test-packages test-full install-deps help

ANSIBLE_LINT := ansible-lint
YAMLLINT     := yamllint
MOLECULE     := molecule

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
	  awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

install-deps: ## Install test dependencies via uv
	uv tool install ansible-lint
	uv tool install yamllint
	uv tool install molecule --with ansible-core
	ansible-galaxy collection install -r requirements.yml

lint: ## Run yamllint and ansible-lint
	$(YAMLLINT) .
	$(ANSIBLE_LINT) .

test: ## Run Molecule default scenario (lint + full role)
	$(MOLECULE) test

test-shell: ## Run Molecule shell-setup-only scenario
	$(MOLECULE) test -s shell

test-packages: ## Run Molecule packages-only scenario
	$(MOLECULE) test -s packages

test-full: lint test ## Run lint then full Molecule test
