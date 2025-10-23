#!/usr/bin/env bash
set -euo pipefail

# Si usas venv:
# source .venv/bin/activate

python3 -V
python3 -m pip install --upgrade pip requests
python3 -m app.tools.test_upsert
