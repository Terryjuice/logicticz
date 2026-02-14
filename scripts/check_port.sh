#!/usr/bin/env bash
set -euo pipefail

PORT="${1:?Usage: $0 <port>}"
URL="http://127.0.0.1:${PORT}"

echo "Checking ${URL} ..."
code=$(curl -s -o /dev/null -w "%{http_code}" "$URL" || true)
if [[ "$code" == "200" || "$code" == "304" ]]; then
  echo "✅ ${URL} is reachable (HTTP ${code})"
  exit 0
fi

echo "❌ ${URL} is not reachable (HTTP ${code:-N/A})"
exit 1
