.PHONY: help install run android ios test test-watch test-coverage typecheck check

NPM ?= npm
JEST_ARGS ?=

help:
	@echo "Self-Growth Client | Local Development"
	@echo "  make install         Install dependencies from the npm lockfile"
	@echo "  make run             Start Expo"
	@echo "  make android         Start Expo and open Android"
	@echo "  make ios             Start Expo and open the iOS Simulator"
	@echo "  make test            Run Jest (pass options with JEST_ARGS)"
	@echo "  make test-watch      Run Jest in watch mode"
	@echo "  make test-coverage   Run Jest and write a coverage report"
	@echo "  make typecheck       Check TypeScript without emitting files"
	@echo "  make check           Run Jest and TypeScript checks"

install:
	$(NPM) ci

run:
	$(NPM) start

android:
	$(NPM) run android

ios:
	$(NPM) run ios

test:
	$(NPM) test -- $(JEST_ARGS)

test-watch:
	$(NPM) run test:watch

test-coverage:
	$(NPM) run test:coverage

typecheck:
	$(NPM) exec --no -- tsc --noEmit

check: test typecheck
