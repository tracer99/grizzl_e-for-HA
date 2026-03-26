# Grizzl-E Home Assistant integration — local development
# Requires: Python 3 with venv (e.g. apt install python3-venv on Debian/Ubuntu)

VENV := .venv
PY := $(VENV)/bin/python
PIP := $(VENV)/bin/pip

.PHONY: venv install setup test lint format format-check clean

$(PY):
	python3 -m venv $(VENV)
	$(PIP) install --upgrade pip wheel

venv: $(PY)

install: $(PY)
	$(PIP) install -r requirements_dev.txt

setup: install

test: $(PY)
	$(PY) -m pytest -v

lint: $(PY)
	$(VENV)/bin/flake8 custom_components tests \
		--count --select=E9,F63,F7,F82 --show-source --statistics
	$(VENV)/bin/flake8 custom_components tests \
		--count --exit-zero --max-complexity=10 --max-line-length=127 --statistics

format: $(PY)
	$(VENV)/bin/isort custom_components tests
	$(VENV)/bin/black custom_components tests

format-check: $(PY)
	$(VENV)/bin/isort --check-only custom_components tests
	$(VENV)/bin/black --check custom_components tests

clean:
	rm -rf $(VENV) .pytest_cache .coverage htmlcov \
		custom_components/grizzl_e/__pycache__ tests/__pycache__
