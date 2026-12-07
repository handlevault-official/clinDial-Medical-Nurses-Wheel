#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_FILE="${SCRIPT_DIR}/nurse-dial-magic-wheel-quick-history.html"

if [ ! -f "$TARGET_FILE" ]; then
  echo "Error: Could not find $TARGET_FILE" >&2
  exit 1
fi

echo "Opening Nurse Dial Magic Wheel: $TARGET_FILE"

if command -v xdg-open >/dev/null 2>&1; then
  xdg-open "$TARGET_FILE" >/dev/null 2>&1 &
elif command -v open >/dev/null 2>&1; then
  open "$TARGET_FILE"
elif command -v start >/dev/null 2>&1; then
  start "$TARGET_FILE"
else
  echo "Open this file in your browser: $TARGET_FILE"
fi
