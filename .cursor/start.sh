#!/usr/bin/env bash
set -euo pipefail
[ ! -d '/agent/repos/odysseus' ] || cd '/agent/repos/odysseus' || exit $?
ODYSSEUS_SKIP_ADMIN_PROMPT=1 ./venv/bin/python setup.py
exec ./venv/bin/python -m uvicorn app:app --host 0.0.0.0 --port 7000
