#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# Módulo de rendimiento para Waybar (power-profiles-daemon)
#   status -> icono según el perfil activo
#   toggle -> activa rendimiento o vuelve a equilibrado
#   performance | balanced | power-saver -> fija ese perfil
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

ICON_POWER_SAVER="󰌪"
ICON_BALANCED="󰗑"
ICON_PERFORMANCE="󰓅"

current_profile() {
  powerprofilesctl get 2>/dev/null || true
}

status() {
  local profile icon label tooltip
  profile="$(current_profile)"
  case "$profile" in
    performance)
      icon="$ICON_PERFORMANCE"
      label="Rendimiento activado"
      ;;
    balanced)
      icon="$ICON_BALANCED"
      label="Rendimiento desactivado"
      ;;
    power-saver)
      icon="$ICON_POWER_SAVER"
      label="Ahorro de energía"
      ;;
    *)
      icon="?"
      profile="unknown"
      label="Perfil no disponible"
      ;;
  esac
  tooltip="$(printf 'Perfil: %s\n%s\nClick: rendimiento/equilibrado · Click derecho: ahorro' "$profile" "$label")"
  jq -cn --arg text "$icon" --arg class "$profile" --arg tooltip "$tooltip" \
    '{text: $text, class: $class, tooltip: $tooltip}'
}

set_profile() {
  local target="$1" message
  case "$target" in
    performance) message="Rendimiento activado" ;;
    balanced) message="Equilibrado" ;;
    power-saver) message="Ahorro de energía activado" ;;
    *)
      echo "perfil inválido: $target" >&2
      exit 1
      ;;
  esac
  if powerprofilesctl set "$target" 2>/dev/null; then
    notify-send -a "Rendimiento" "Perfil de energía" "$message" 2>/dev/null || true
  else
    notify-send -a "Rendimiento" "Perfil de energía" "No se pudo cambiar a $target" 2>/dev/null || true
  fi
}

toggle() {
  if [ "$(current_profile)" = "performance" ]; then
    set_profile balanced
  else
    set_profile performance
  fi
}

case "${1:-status}" in
  status) status ;;
  toggle) toggle ;;
  performance | balanced | power-saver) set_profile "$1" ;;
  *)
    echo "uso: $(basename "$0") [status|toggle|performance|balanced|power-saver]" >&2
    exit 1
    ;;
esac
