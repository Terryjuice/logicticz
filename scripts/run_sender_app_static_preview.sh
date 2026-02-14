#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$ROOT_DIR/sender_app"
PORT="${1:-8088}"
BIND_HOST="${2:-0.0.0.0}"

cd "$ROOT_DIR"
./scripts/setup_flutter_local.sh >/dev/null
export PATH="$ROOT_DIR/.local/flutter/bin:$PATH"

cd "$APP_DIR"
flutter pub get >/dev/null
flutter build web >/dev/null

cd build/web

echo "🌐 Static preview started"
echo "   Bind host: ${BIND_HOST}"
echo "   Port: ${PORT}"
echo "   Local check in container: http://127.0.0.1:${PORT}"
echo ""
echo "❗ Если у вас открыт браузер на ВАШЕМ ПК, localhost:${PORT} не сработает без проброса порта контейнера."
echo "   Откройте вкладку Ports в вашей среде и опубликуйте порт ${PORT}, затем откройте выданный URL."

exec python -m http.server "$PORT" --bind "$BIND_HOST"
