#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

CACHE_FILE="${XDG_RUNTIME_DIR:-/tmp}/waybar-peripheral-battery.tsv"
ORDER=(keyboard mouse headset)

declare -A PCT=() NAME=() LEVEL=() STATUS=() TTE=()
have_any=0

icon_for() {
  case "$1" in
    keyboard) printf '󰌌' ;;
    mouse) printf '󰍽' ;;
    headset) printf '󰋋' ;;
    *) printf '󰂑' ;;
  esac
}

label_for() {
  case "$1" in
    keyboard) printf 'Teclado' ;;
    mouse) printf 'Mouse' ;;
    headset) printf 'Auriculares' ;;
    *) printf 'Dispositivo' ;;
  esac
}

color_for() {
  local pct="$1"
  if [ "$pct" -le 15 ]; then
    printf '%s' "${PERIPHERAL_RED:-#f7768e}"
  elif [ "$pct" -le 30 ]; then
    printf '%s' "${PERIPHERAL_ORANGE:-#ff9e64}"
  elif [ "$pct" -le 50 ]; then
    printf '%s' "${PERIPHERAL_YELLOW:-#e0af68}"
  elif [ "$pct" -le 75 ]; then
    printf '%s' "${PERIPHERAL_GREEN:-#9ece6a}"
  else
    printf '%s' "${PERIPHERAL_BLUE:-#7aa2f7}"
  fi
}

# ── Logitech HID++ (teclado + mouse; headset solo como fallback) ──
load_logi() {
  command -v openlogi >/dev/null 2>&1 || return 1
  local logi kind name pct level status
  logi="$(openlogi api devices 2>/dev/null)" || return 1
  [ -n "$logi" ] || return 1
  jq -e '(.ok == true) and ((.data.inventory // "") == "ready")' >/dev/null 2>&1 <<<"$logi" || return 1

  while IFS=$'\t' read -r kind name pct level status; do
    [ -n "${kind:-}" ] || continue
    [ -n "${pct:-}" ] || continue
    # Los cascos se leen mejor con headsetcontrol; no pisar esa lectura
    [ "$kind" = "headset" ] && [ -n "${PCT[headset]:-}" ] && continue
    PCT["$kind"]="$pct"
    NAME["$kind"]="$name"
    LEVEL["$kind"]="${level:-}"
    STATUS["$kind"]="${status:-}"
    have_any=1
  done < <(
    jq -r '
      [ "keyboard", "mouse", "headset" ] as $order
      | $order[] as $k
      | .data.devices[]
      | select(.kind == $k and .online and .battery.percentage != null)
      | "\(.kind)\t\(.name)\t\(.battery.percentage)\t\(.battery.level)\t\(.battery.status)"
    ' <<<"$logi" 2>/dev/null
  )
}

# ── Cascos USB ──
load_headset() {
  command -v headsetcontrol >/dev/null 2>&1 || return 1
  local hs name pct tte
  hs="$(headsetcontrol -b -o json 2>/dev/null)" || return 1
  [ -n "$hs" ] || return 1
  IFS=$'\t' read -r name pct tte < <(
    jq -r '
      [ .devices[] | select(.battery.status == "BATTERY_AVAILABLE") ][0]
      | if . == null then empty
        else "\(.product)\t\(.battery.level)\t\(.battery.time_to_empty_min // empty)"
        end
    ' <<<"$hs" 2>/dev/null
  )
  [ -n "${pct:-}" ] || return 1
  PCT[headset]="$pct"
  NAME[headset]="$name"
  LEVEL[headset]=""
  STATUS[headset]=""
  TTE[headset]="${tte:-}"
  have_any=1
}

# ── Caché de la última lectura buena (solo se usa si el poll actual no dio nada) ──
save_cache() {
  local kind
  : >"$CACHE_FILE" 2>/dev/null || return 0
  for kind in "${ORDER[@]}"; do
    [ -n "${PCT[$kind]:-}" ] || continue
    printf '%s\t%s\t%s\n' "$kind" "${PCT[$kind]}" "${NAME[$kind]:-}" >>"$CACHE_FILE"
  done
}

load_cache() {
  [ -r "$CACHE_FILE" ] || return 1
  local kind pct name
  while IFS=$'\t' read -r kind pct name; do
    [ -n "${kind:-}" ] || continue
    [ -n "${pct:-}" ] || continue
    PCT["$kind"]="$pct"
    NAME["$kind"]="${name:-}"
    LEVEL["$kind"]=""
    STATUS["$kind"]=""
    have_any=1
  done <"$CACHE_FILE"
  [ "$have_any" -eq 1 ]
}

# ── Recolección: reintenta al inicio por si OpenLogi aún no está listo ──
load_headset || true
for _ in $(seq 1 10); do
  load_logi && break
  sleep 0.4
done

if [ "$have_any" -eq 0 ]; then
  load_cache || true
fi

# ── Render: siempre los 3 slots, en orden fijo ──
segments=()
lines=()
separator=" <span foreground=\"${PERIPHERAL_GRAY:-#565f89}\">│</span> "

for kind in "${ORDER[@]}"; do
  icon="$(icon_for "$kind")"
  label="$(label_for "$kind")"
  pct="${PCT[$kind]:-}"

  if [ -z "$pct" ]; then
    segments+=("$icon --")
    lines+=("$label · sin datos")
    continue
  fi

  name="${NAME[$kind]:-$label}"
  level="${LEVEL[$kind]:-}"
  status="${STATUS[$kind]:-}"
  tte="${TTE[$kind]:-}"
  detail="$pct%"
  [ -n "$level" ] && detail="$detail · $level"
  [ -n "$status" ] && detail="$detail · $status"
  if [ -n "$tte" ] && [ "$tte" -gt 0 ] 2>/dev/null; then
    detail="$detail · ~$((tte / 60)) h restantes"
  fi

  if [ "$status" = "charging" ]; then
    icon="󰂄"
  fi

  color="$(color_for "$pct")"
  segments+=("<span foreground=\"$color\">$icon</span> $pct%")
  lines+=("$name · $detail")
done

[ "$have_any" -eq 1 ] && save_cache

tooltip="$(printf '%s\n' "${lines[@]}")"
tooltip="${tooltip%$'\n'}"

text=""
for segment in "${segments[@]}"; do
  [ -n "$text" ] && text+="$separator"
  text+="$segment"
done

jq -nc \
  --arg text "$text" \
  --arg tooltip "$tooltip" \
  '{text: $text, tooltip: $tooltip}'
