#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$ROOT_DIR/sender_app"
PORT="${1:-7357}"

cd "$ROOT_DIR"
./scripts/setup_flutter_local.sh >/dev/null
export PATH="$ROOT_DIR/.local/flutter/bin:$PATH"

cd "$APP_DIR"
flutter pub get >/dev/null
flutter create --platforms=web . >/dev/null

echo "🚀 Starting Flutter web-server preview on 0.0.0.0:${PORT}"
echo "   Open in browser: http://127.0.0.1:${PORT}"
echo "   (If it doesn't open, use your IDE/Container Ports tab to forward ${PORT})"

exec flutter run -d web-server --web-hostname 0.0.0.0 --web-port "$PORT"
