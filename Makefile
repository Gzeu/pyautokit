# PyAutokit Makefile
# Usage: make <target>

.PHONY: help install dev test lint format clean build publish check

# Default target
help:
	@echo "PyAutokit Development Commands"
	@echo "==============================="
	@echo ""
	@echo "Setup:"
	@echo "  install          Install package in development mode"
	@echo "  dev              Install with all dev dependencies"
	@echo "  pre-commit       Install pre-commit hooks"
	@echo ""
	@echo "Testing:"
	@echo "  test             Run all tests"
	@echo "  test-cov         Run tests with coverage report"
	@echo "  test-cov-html    Generate HTML coverage report"
	@echo "  test-quick       Run tests without coverage (fast)"
	@echo ""
	@echo "Code Quality:"
	@echo "  lint             Run flake8, mypy, and bandit"
	@echo "  format           Format code with black and isort"
	@echo "  format-check     Check formatting without changes"
	@echo "  check            Run all quality checks"
	@echo ""
	@echo "Build & Publish:"
	@echo "  clean            Remove build artifacts"
	@echo "  build            Build source and wheel distributions"
	@echo "  publish-test     Publish to TestPyPI"
	@echo "  publish          Publish to PyPI"
	@echo ""
	@echo "Utilities:"
	@echo "  security         Run security scan"
	@echo "  docs             Generate documentation"
	@echo "  bump-patch       Bump patch version (1.0.0 -> 1.0.1)"
	@echo "  bump-minor       Bump minor version (1.0.0 -> 1.1.0)"
	@echo "  bump-major       Bump major version (1.0.0 -> 2.0.0)"

# Installation
install:
	pip install -e .

dev:
	pip install -e ".[all]"

pre-commit:
	pip install pre-commit
	pre-commit install
	pre-commit run --all-files

# Testing
test:
	pytest tests/ -v --tb=short

test-cov:
	pytest tests/ -v --cov=pyautokit --cov-report=term-missing

test-cov-html:
	pytest tests/ --cov=pyautokit --cov-report=html
	@echo "Open htmlcov/index.html for coverage report"

test-quick:
	pytest tests/ -v -x --tb=line --no-cov

# Code Quality
lint:
	@echo "Running flake8..."
	flake8 pyautokit/ tests/ --count --show-source --statistics
	@echo "Running mypy..."
	mypy pyautokit/ --ignore-missing-imports
	@echo "Running bandit..."
	bandit -r pyautokit/ -x tests/

format:
	black pyautokit/ tests/ examples/
	isort pyautokit/ tests/ examples/

format-check:
	black --check pyautokit/ tests/ examples/
	isort --check-only pyautokit/ tests/ examples/

check: format-check lint test

# Build & Publish
clean:
	rm -rf build/ dist/ *.egg-info .pytest_cache .coverage htmlcov .mypy_cache
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete

build: clean
	python -m build
	twine check dist/*

publish-test:
	twine upload --repository testpypi dist/*

publish:
	twine upload dist/*

# Security
security:
	bandit -r pyautokit/ -f json -o security-report.json
	@echo "Security report saved to security-report.json"

# Documentation
docs:
	cd docs && make html

# Version bumping
bump-patch:
	@python -c "import tomllib; d=tomllib.load(open('pyproject.toml','rb')); v=d['project']['version'].split('.'); print('.'.join(v[:-1]+[str(int(v[-1])+1)]))" > .new_version
	@sed -i "s/version=.*/version=\"$(cat .new_version)\"/g" pyproject.toml
	@rm .new_version
	@echo "Updated version"

bump-minor:
	@python -c "import tomllib; d=tomllib.load(open('pyproject.toml','rb')); v=d['project']['version'].split('.'); print('.'.join(v[:-2]+[str(int(v[-2])+1),'0']))" > .new_version
	@sed -i "s/version=.*/version=\"$(cat .new_version)\"/g" pyproject.toml
	@rm .new_version
	@echo "Updated version"

bump-major:
	@python -c "import tomllib; d=tomllib.load(open('pyproject.toml','rb')); v=d['project']['version'].split('.'); print(str(int(v[0])+1)+'.0.0')" > .new_version
	@sed -i "s/version=.*/version=\"$(cat .new_version)\"/g" pyproject.toml
	@rm .new_version
	@echo "Updated version"

# Quick commands for common tasks
all: dev pre-commit check