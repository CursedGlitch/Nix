#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -euo pipefail

ICON_POWER_SAVER="󰌪"
ICON_BALANCED="󰗑"
ICON_PERFORMANCE="󰓅"

status() {
  local profile icon
  profile="$(powerprofilesctl get)"
  case "$profile" in
    power-saver) icon="$ICON_POWER_SAVER" ;;
    balanced) icon="$ICON_BALANCED" ;;
    performance) icon="$ICON_PERFORMANCE" ;;
    *) icon="?" ;;
  esac
  printf '{"text":"%s  ","class":"%s","tooltip":"Perfil: %s\\nClick: alternar · Scroll: forzar"}\n' \
    "$icon" "$profile" "$profile"
}

case "${1:-status}" in
  status)
    status
    exit 0
    ;;
  toggle)
    if [ "$(powerprofilesctl get)" = "power-saver" ]; then
      powerprofilesctl set balanced
    else
      powerprofilesctl set power-saver
    fi
    ;;
  power-saver | balanced | performance)
    powerprofilesctl set "$1"
    ;;
  *)
    echo "uso: $(basename "$0") [status|toggle|power-saver|balanced|performance]" >&2
    exit 1
    ;;
esac

notify-send -a Power "Perfil de energía" "$(powerprofilesctl get)" 
