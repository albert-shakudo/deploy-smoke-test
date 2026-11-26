#!/usr/bin/env bash
# Shakudo microservice entrypoint for the smoke test.
# The platform clones the repo to /tmp/git/monorepo and runs this file.
set -euo pipefail
cd "$(dirname "$0")"

PORT="${PORT:-8787}"

echo "=== deploy-smoke-test starting on port ${PORT} ==="
echo "=== host: $(hostname) ==="
echo "=== python: $(python3 --version 2>&1) ==="

exec python3 -m http.server "${PORT}" --bind 0.0.0.0
