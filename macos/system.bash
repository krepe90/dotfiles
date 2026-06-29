#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

osascript -e 'tell application "System Settings" to quit' >/dev/null 2>&1 || true
osascript -e 'tell application "System Preferences" to quit' >/dev/null 2>&1 || true

system_preferences=(
  general
  dock
  mission-control
  keyboard
  input
  finder
  screenshots
  trackpad
)

for pane in "${system_preferences[@]}"; do
  file="${SCRIPT_DIR}/system/${pane}.bash"
  [ -f "$file" ] && source "$file"
done
