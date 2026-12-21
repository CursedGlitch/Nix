#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# Interruptor de GameMode para Waybar
#   Activo mientras viva el proceso `gamemoded -r` guardado en el pidfile.
#   status -> icono y estado
#   toggle -> activa (lanza el proceso) o desactiva (lo termina)
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

PIDFILE="${XDG_RUNTIME_DIR:-/tmp}/waybar-gamemode.pid"
ICON="󰊗"

holder_pid() {
  local pid cmdline
  [ -r "$PIDFILE" ] || return 1
  pid="$(cat "$PIDFILE" 2>/dev/null || true)"
  if [[ "$pid" =~ ^[0-9]+$ ]] && kill -0 "$pid" 2>/dev/null; then
    cmdline="$(tr '\0' ' ' <"/proc/$pid/cmdline" 2>/dev/null || true)"
    if [[ "$cmdline" == *"/gamemoded -r"* ]]; then
      printf '%s' "$pid"
      return 0
    fi
  fi
  rm -f "$PIDFILE"
  return 1
}

status() {
  local class state tooltip
  if holder_pid >/dev/null; then
    class="active"
    state="activado"
  else
    class="inactive"
    state="desactivado"
  fi
  if [ "$class" = "active" ]; then
    tooltip="$(printf 'Gamemode: %s\nClick: desactivar' "$state")"
  else
    tooltip="$(printf 'Gamemode: %s\nClick: activar' "$state")"
  fi
  jq -cn --arg text "$ICON" --arg class "$class" --arg tooltip "$tooltip" \
    '{text: $text, class: $class, tooltip: $tooltip}'
}

start() {
  holder_pid >/dev/null && return 0
  rm -f "$PIDFILE"
  nohup gamemoded -r </dev/null >/dev/null 2>&1 &
  printf '%s\n' "$!" >"$PIDFILE"
  disown 2>/dev/null || true
}

stop() {
  local pid
  if pid="$(holder_pid)"; then
    kill "$pid" 2>/dev/null || true
  fi
  rm -f "$PIDFILE"
}

toggle() {
  if holder_pid >/dev/null; then
    stop
    notify-send -a "Gamemode" "GameMode" "Desactivado" 2>/dev/null || true
  else
    start
    notify-send -a "Gamemode" "GameMode" "Activado" 2>/dev/null || true
  fi
}

case "${1:-status}" in
  status) status ;;
  toggle) toggle ;;
  off) stop ;;
  *)
    echo "uso: $(basename "$0") [status|toggle|off]" >&2
    exit 1
    ;;
esac
