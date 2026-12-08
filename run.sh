#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="${1:-main}"

usage() {
  cat <<'EOF'
Usage: ./run.sh [OPTION]

Options:
  main, --main       Open ClinDial 10-Dial Wheel (index.html) in browser (default)
  history, --history Open Nurse Dial Magic Wheel & Vitals Log (history.html) in browser
  serve, --serve     Start local Node.js/Express server on http://0.0.0.0:3000
  -h, --help         Show this help message
EOF
}

open_in_browser() {
  local target_file="$1"
  local label="$2"

  if [ ! -f "$target_file" ]; then
    echo "Error: Could not find $target_file" >&2
    exit 1
  fi

  echo "Opening ${label}: ${target_file}"

  if command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$target_file" >/dev/null 2>&1 &
  elif command -v open >/dev/null 2>&1; then
    open "$target_file"
  elif command -v cmd.exe >/dev/null 2>&1; then
    cmd.exe /c start "" "$target_file" >/dev/null 2>&1
  else
    echo "No browser launcher found. Open this file manually: ${target_file}"
  fi
}

case "$MODE" in
  main|--main)
    open_in_browser "${SCRIPT_DIR}/index.html" "ClinDial (10 Dials)"
    ;;
  history|--history)
    open_in_browser "${SCRIPT_DIR}/history.html" "Nurse Dial Magic Wheel & Vitals History"
    ;;
  serve|--serve)
    if ! command -v node >/dev/null 2>&1; then
      echo "Error: Node.js is required to run the server." >&2
      exit 1
    fi
    if [ ! -d "${SCRIPT_DIR}/node_modules/express" ]; then
      echo "Installing dependencies..."
      npm --prefix "$SCRIPT_DIR" install
    fi
    echo "Starting ClinDial server on http://localhost:${PORT:-3000}"
    exec node "${SCRIPT_DIR}/server.js"
    ;;
  -h|--help)
    usage
    ;;
  *)
    echo "Error: Unknown option '$MODE'" >&2
    usage >&2
    exit 1
    ;;
esac
