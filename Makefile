.DEFAULT_GOAL := check

SHELL := /bin/bash -euo pipefail

.PHONY: lint
lint:
	bun fmt --check
	for file in Casks/*.rb Formula/*.rb; do [ -e "$$file" ] || continue; ruby -c "$$file"; done

.PHONY: lint-fix
lint-fix:
	bun fmt

.PHONY: check-static
check-static: lint
	lefthook validate
	actionlint

.PHONY: check-static-fix
check-static-fix: lint-fix
	$(MAKE) check-static

.PHONY: check
check: check-static

.PHONY: check-fix
check-fix: lint-fix
	$(MAKE) check
