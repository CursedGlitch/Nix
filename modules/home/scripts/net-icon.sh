#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

iface="${1:-wlan0}"
state="disconnected"
icon="󰤭"

operstate() { cat "/sys/class/net/$1/operstate" 2>/dev/null || echo down; }

for e in /sys/class/net/e*; do
  [ -e "$e" ] || continue
  if [ "$(operstate "$(basename "$e")")" = "up" ]; then
    state="ethernet"
    icon="󰈀"
    break
  fi
done

if [ "$state" = "disconnected" ] && [ "$(operstate "$iface")" = "up" ]; then
  state="wifi"
  icon="󰤨"
fi

printf '{"text":"%s","class":"%s"}\n' "$icon" "$state"
