#!/usr/bin/env bash
set -euo pipefail
[ ! -d '/agent/repos/odysseus' ] || cd '/agent/repos/odysseus' || exit $?
python3 -m venv venv
./venv/bin/python -m pip install --require-hashes --only-binary=:all: --no-deps -r requirements-bootstrap.txt
./venv/bin/python -m pip install -r requirements-dev.txt
npm ci --ignore-scripts --no-audit --no-fund
npx playwright install chromium
