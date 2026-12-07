#!/bin/bash

set -e

# Use the Python installed by the dev container feature and keep project
# dependencies isolated from the system interpreter.
PYTHON="/usr/local/python/current/bin/python"
if [ ! -x "$PYTHON" ]; then
  echo "Python feature is unavailable at $PYTHON" >&2
  exit 1
fi

"$PYTHON" -m venv .venv
.venv/bin/python -m pip install --upgrade pip
.venv/bin/python -m pip install -r requirements.txt

# Prepare MongoDB Development DB
bash ./.devcontainer/installMongoDB.sh
bash ./.devcontainer/startMongoDB.sh
