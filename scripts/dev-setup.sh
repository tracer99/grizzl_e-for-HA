#!/usr/bin/env bash
# Create a virtualenv and install development dependencies.
# If pip fails building packages like lru-dict (missing Python.h), install
# build-essential and python3.X-dev — see README "Development" troubleshooting.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if ! python3 -m venv --help >/dev/null 2>&1; then
  echo "python3 venv is not available. On Debian/Ubuntu: sudo apt install python3-venv" >&2
  exit 1
fi

python3 -m venv .venv
.venv/bin/pip install --upgrade pip wheel
.venv/bin/pip install -r requirements_dev.txt

echo ""
echo "Done. Activate the environment:"
echo "  source .venv/bin/activate"
echo "Then run tests: pytest -v"
