#!/bin/bash

set -e

if command -v apt-get >/dev/null 2>&1; then
  curl -fsSL https://www.mongodb.org/static/pgp/server-7.0.asc |
    sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/mongodb-server-7.0.gpg
  echo "deb [ arch=amd64,arm64 signed-by=/etc/apt/trusted.gpg.d/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" |
    sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
  sudo apt-get update
  sudo apt-get install -y mongodb-org

  sudo mkdir -p /data/db
  sudo chown -R mongodb:mongodb /data/db
elif command -v apk >/dev/null 2>&1; then
  echo "MongoDB Server is not available as an Alpine package." >&2
  echo "Use the repository's Ubuntu dev container or provide a reachable MongoDB instance." >&2
  exit 1
else
  echo "Unsupported development container distribution." >&2
  exit 1
fi
