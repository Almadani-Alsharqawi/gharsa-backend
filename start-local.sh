#!/usr/bin/env bash
set -e

if [ ! -f .env ]; then
  echo ".env not found"
  exit 1
fi

export $(grep -v '^#' .env | xargs)

npm ci
npm run build
npm run start
    