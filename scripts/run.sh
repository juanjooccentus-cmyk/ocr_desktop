#!/usr/bin/env bash
set -e
if [ ! -f ".venv/bin/python" ]; then
  echo "[INFO] Crea primero el entorno e instala requirements."
  echo "      python3 -m venv .venv && source .venv/bin/activate && pip install -r app/requirements.txt"
  exit 1
fi
. .venv/bin/activate
python -m app.app.main
