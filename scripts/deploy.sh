#!/usr/bin/env bash
set -euo pipefail

APP_NAME="${APP_NAME:-teamspeak6-server}"
REGION="${REGION:-dfw}"

# Render fly.toml from template so template users don't collide on app name
cp fly.toml.template fly.toml
sed -i.bak "s/__APP_NAME__/${APP_NAME}/g" fly.toml
sed -i.bak "s/__REGION__/${REGION}/g" fly.toml
rm -f fly.toml.bak

echo "App name: ${APP_NAME}"
echo "Region:   ${REGION}"
echo

# Create app (ignore if already exists)
fly apps create "${APP_NAME}" >/dev/null 2>&1 || true

# Create persistent volume for SQLite + logs (ignore if already exists)
fly volumes create tsdata --region "${REGION}" --size 1 >/dev/null 2>&1 || true

# Deploy
fly deploy -c fly.toml
