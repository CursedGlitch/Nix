#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

icon_disconnected="󰤭"
icon_wifi="󰤨"
icon_ethernet="󱂇"

link_up() {
  local iface="$1"
  [ -e "/sys/class/net/$iface" ] || return 1
  [ "$(cat "/sys/class/net/$iface/operstate" 2>/dev/null)" = "up" ]
}

has_ipv4() {
  ip -4 -o addr show dev "$1" 2>/dev/null | grep -q ' inet '
}

has_connection() {
  link_up "$1" && has_ipv4 "$1"
}

ipv4_of() {
  ip -4 -o addr show dev "$1" 2>/dev/null | awk '{print $4; exit}'
}

# ── Prioridad: Ethernet ──
for path in /sys/class/net/e*; do
  [ -e "$path" ] || continue
  iface="${path##*/}"
  if has_connection "$iface"; then
    addr="$(ipv4_of "$iface")"
    tooltip="Ethernet · ${iface}${addr:+ · $addr}"
    jq -cn --arg text "$icon_ethernet" --arg tooltip "$tooltip" \
      '{text: $text, class: "ethernet", tooltip: $tooltip}'
    exit 0
  fi
done

# ── Fallback: WiFi ──
for path in /sys/class/net/wl*; do
  [ -e "$path" ] || continue
  iface="${path##*/}"
  if has_connection "$iface"; then
    addr="$(ipv4_of "$iface")"
    ssid="$(iw dev "$iface" link 2>/dev/null | sed -n 's/^[[:space:]]*SSID: //p' | head -n1 || true)"
    tooltip="WiFi${ssid:+ · $ssid}${addr:+ · $addr}"
    jq -cn --arg text "$icon_wifi" --arg tooltip "$tooltip" \
      '{text: $text, class: "wifi", tooltip: $tooltip}'
    exit 0
  fi
done

# ── Enlace activo pero sin IPv4 (sin IP) ──
for path in /sys/class/net/e* /sys/class/net/wl*; do
  [ -e "$path" ] || continue
  iface="${path##*/}"
  if link_up "$iface"; then
    jq -cn --arg text "$icon_disconnected" \
      '{text: $text, class: "disconnected", tooltip: "Sin IP"}'
    exit 0
  fi
done

# ── Sin conexión ──
jq -cn --arg text "$icon_disconnected" \
  '{text: $text, class: "disconnected", tooltip: "Sin conexión"}'
