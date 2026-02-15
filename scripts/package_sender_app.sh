#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

OUTPUT_DIR="${1:-dist}"
ARCHIVE_NAME="${2:-sender_app_project.zip}"
OUTPUT_PATH="$OUTPUT_DIR/$ARCHIVE_NAME"

if [[ ! -d "sender_app" ]]; then
  echo "❌ sender_app directory not found in: $ROOT_DIR"
  exit 1
fi

mkdir -p "$OUTPUT_DIR"
rm -f "$OUTPUT_PATH"

zip -r "$OUTPUT_PATH" sender_app \
  -x "sender_app/build/*" \
  -x "sender_app/.dart_tool/*" \
  -x "sender_app/.packages" \
  -x "sender_app/.flutter-plugins" \
  -x "sender_app/.flutter-plugins-dependencies"

echo "✅ Archive created: $OUTPUT_PATH"
