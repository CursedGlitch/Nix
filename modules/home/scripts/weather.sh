#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

LOCATION="${WEATHER_LOCATION:-Maracaibo}"
CACHE_FILE="${XDG_RUNTIME_DIR:-/tmp}/waybar-weather.json"

data="$(curl -fsS --max-time 8 "https://wttr.in/${LOCATION}?format=j1&lang=es" 2>/dev/null)" || data=""

if [ -n "$data" ] && jq -e '.current_condition[0]' >/dev/null 2>&1 <<<"$data"; then
  readarray -t values < <(
    jq -r '
      .current_condition[0] as $c
      | [
          ($c.weatherCode // ""),
          ($c.temp_C // "--"),
          ($c.FeelsLikeC // "--"),
          ($c.humidity // "--"),
          ($c.windspeedKmph // "--"),
          ($c.lang_es[0].value // $c.weatherDesc[0].value // "Sin descripción")
        ][]
    ' <<<"$data"
  )

  code="${values[0]:-}"
  temp="${values[1]:---}"
  feels="${values[2]:---}"
  humidity="${values[3]:---}"
  wind="${values[4]:---}"
  desc="${values[5]:-Sin descripción}"

  case "$code" in
    113) icon="󰖙"; class="sunny" ;;
    116) icon="󰖕"; class="partly-cloudy" ;;
    119 | 122) icon="󰖐"; class="cloudy" ;;
    143 | 248 | 260) icon="󰖑"; class="fog" ;;
    200 | 386 | 389 | 392 | 395) icon="󰖓"; class="thunder" ;;
    179 | 227 | 230 | 323 | 326 | 329 | 332 | 335 | 338 | 368 | 371) icon="󰖘"; class="snow" ;;
    362 | 365 | 374 | 377) icon="󰙿"; class="sleet" ;;
    302 | 305 | 308 | 356 | 359) icon="󰖖"; class="pouring" ;;
    176 | 263 | 266 | 281 | 284 | 293 | 296 | 299 | 311 | 314 | 317 | 320 | 353) icon="󰖗"; class="rain" ;;
    *) icon="󰖐"; class="cloudy" ;;
  esac

  output="$(
    jq -cn \
      --arg icon "$icon" \
      --arg temp "$temp" \
      --arg class "$class" \
      --arg location "$LOCATION" \
      --arg desc "$desc" \
      --arg feels "$feels" \
      --arg humidity "$humidity" \
      --arg wind "$wind" \
      '{
        text: "\($icon) \($temp)°C",
        class: $class,
        tooltip: "\($location): \($desc)\nSensación \($feels)°C · Humedad \($humidity)% · Viento \($wind) km/h"
      }'
  )"

  printf '%s\n' "$output" >"$CACHE_FILE"
  printf '%s\n' "$output"
elif [ -s "$CACHE_FILE" ]; then
  cat "$CACHE_FILE"
else
  jq -cn --arg location "$LOCATION" '{
    text: "󰖐 --°C",
    class: "error",
    tooltip: "\($location): sin datos del clima"
  }'
fi
