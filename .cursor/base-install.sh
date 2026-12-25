#!/usr/bin/env bash
set -euo pipefail
cd /tmp
sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
  python3.12-venv=3.12.3-1ubuntu0.19 \
  bubblewrap=0.9.0-1ubuntu0.3
