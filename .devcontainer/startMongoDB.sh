#!/bin/bash

set -e

if ! command -v mongod >/dev/null 2>&1; then
  echo "mongod is not installed. Run installMongoDB.sh in an Ubuntu dev container." >&2
  exit 1
fi

if pgrep -x mongod >/dev/null 2>&1; then
  echo "MongoDB is already running."
else
  sudo mkdir -p /data/db
  if id mongodb >/dev/null 2>&1; then
    sudo mongod --fork --logpath /var/log/mongodb/mongod.log --dbpath /data/db --bind_ip 127.0.0.1
  else
    mkdir -p /tmp/mongodb-data
    mongod --fork --logpath /tmp/mongodb.log --dbpath /tmp/mongodb-data --bind_ip 127.0.0.1
  fi
fi

echo "MongoDB has been started successfully!"
mongod --version