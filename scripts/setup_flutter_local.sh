#!/usr/bin/env bash
set -euo pipefail

# Installs Flutter SDK locally into .local/flutter for this repo (no system-wide install).
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOCAL_DIR="$ROOT_DIR/.local"
SDK_DIR="$LOCAL_DIR/flutter"
ARCHIVE="$LOCAL_DIR/flutter.tar.xz"

mkdir -p "$LOCAL_DIR"

if [[ ! -x "$SDK_DIR/bin/flutter" ]]; then
  echo "📥 Resolving latest stable Flutter archive..."
  ARCHIVE_PATH=$(python - <<'PY'
import json, urllib.request
obj=json.load(urllib.request.urlopen('https://storage.googleapis.com/flutter_infra_release/releases/releases_linux.json'))
cur=obj['current_release']['stable']
release=next(r for r in obj['releases'] if r['hash']==cur)
print(f"{obj['base_url']}/{release['archive']}")
PY
)

  echo "⬇️ Downloading $ARCHIVE_PATH"
  curl -L "$ARCHIVE_PATH" -o "$ARCHIVE"
  echo "📦 Extracting Flutter SDK..."
  tar -xf "$ARCHIVE" -C "$LOCAL_DIR"
fi

git config --global --add safe.directory "$SDK_DIR" || true

export PATH="$SDK_DIR/bin:$PATH"
flutter --version

echo
echo "✅ Flutter is ready for this shell."
echo "Run:"
echo "  export PATH=\"$SDK_DIR/bin:\$PATH\""
echo "  cd sender_app"
echo "  flutter pub get"
echo "  flutter create --platforms=web ."
echo "  flutter run -d web-server --web-hostname 0.0.0.0 --web-port 7357"
