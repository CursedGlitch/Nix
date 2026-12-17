#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

iface="${1:-}"
if [ -z "$iface" ]; then

  iface="$(ls /sys/class/net 2>/dev/null | grep -m1 '^wl' || true)"
fi
state="disconnected"
icon="󰤭"

operstate() { cat "/sys/class/net/$1/operstate" 2>/dev/null || echo down; }

if [ -n "$iface" ] && [ "$(operstate "$iface")" = "up" ]; then
  state="wifi"
  icon="󰤨"
else
  for e in /sys/class/net/e*; do
    [ -e "$e" ] || continue
    if [ "$(operstate "$(basename "$e")")" = "up" ]; then
      state="ethernet"
      icon="󰈀"
      break
    fi
  done
fi

printf '{"text":"%s","class":"%s"}\n' "$icon" "$state"
