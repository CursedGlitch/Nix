#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

# ── Animation ──
RELEASE_EVERY=2
DECAY_EVERY=4
GRACE_FRAMES=4
HOLD_FRAMES=40
ATTACK_STEP=4

host=$(hostname -s 2>/dev/null || hostname)
base_config="${CAVA_CONFIG:-$HOME/Nix/modules/home/gui/waybar/cava.config}"
config="$base_config"

case "$host" in
  crow|crowy)
    sink=$(wpctl inspect @DEFAULT_AUDIO_SINK@ 2>/dev/null |
      sed -n 's/.*node.name = "\(.*\)"/\1/p' | head -n1)
    if [ -n "${sink:-}" ]; then
      config="${XDG_RUNTIME_DIR:-/tmp}/cava-${host}.config"

      awk -v src="${sink}.monitor" '
        /^\[input\]$/ { in_input = 1 }
        /^\[/ && !/^\[input\]$/ { in_input = 0 }
        in_input && /^source[[:space:]]*=/ { print "source = " src; next }
        { print }
      ' "$base_config" >"$config.$$" && mv -f "$config.$$" "$config"
    fi
    ;;
esac

glyphs=(' ' '▂' '▃' '▄' '▅' '▆' '▇' '█')
declare -a shown=() targets=()

emit_levels() {
  local text='' i v
  for i in "${!shown[@]}"; do
    v=${shown[i]}
    (( v < 0 )) && v=0
    (( v > 7 )) && v=7
    (( i > 0 )) && text+=' '
    text+="${glyphs[v]}"
  done
  printf '{"text": "%s"}\n' "$text"
}

parse_line() {
  local IFS=';'
  local -a raw
  read -ra raw <<< "${1%;}"
  targets=()
  local v
  for v in "${raw[@]}"; do
    v=${v//[^0-9]/}
    [[ -z $v ]] && v=0
    (( v > 7 )) && v=7
    targets+=("$v")
  done
}

main() {
  local line i v any drop s t
  local phase=hidden
  local silence=0 tick=0 hold=0 frame=0

  while IFS= read -r line; do
    [[ -z $line ]] && continue
    parse_line "$line"

    any=0
    for v in "${targets[@]}"; do (( v > 0 )) && { any=1; break; }; done

    # ── Audio ──
    if (( any )); then
      if [[ $phase != play ]]; then
        shown=()
        for i in "${!targets[@]}"; do shown[i]=0; done
      fi
      silence=0
      phase=play
      frame=$(( frame + 1 ))

      drop=0
      (( frame % RELEASE_EVERY == 0 )) && drop=1

      for i in "${!targets[@]}"; do
        t=${targets[i]}
        s=${shown[i]:-0}
        if (( s < t )); then
          s=$(( s + ATTACK_STEP ))
          (( s > t )) && s=$t
        elif (( drop && s > t )); then
          s=$(( s - 1 ))
        fi
        shown[i]=$s
      done
      emit_levels
      continue
    fi

    # ── Silent ──
    if [[ $phase == play ]]; then
      silence=$(( silence + 1 ))
      if (( silence <= GRACE_FRAMES )); then
        emit_levels            
      else
        phase=decay
        tick=0
        emit_levels
      fi
      continue
    fi

    if [[ $phase == decay ]]; then
      tick=$(( tick + 1 ))
      if (( tick % DECAY_EVERY == 0 )); then
        any=0
        for i in "${!shown[@]}"; do
          if (( shown[i] > 0 )); then
            shown[i]=$(( shown[i] - 1 ))
            any=1
          fi
        done
        (( any == 0 )) && { phase=hold; hold=0; }
      fi
      emit_levels
      continue
    fi

    if [[ $phase == hold ]]; then
      hold=$(( hold + 1 ))
      if (( hold >= HOLD_FRAMES )); then
        phase=hidden
        printf '{"text": ""}\n'
      else
        emit_levels
      fi
      continue
    fi

  done < <(cava -p "$config" 2>/dev/null)
}

main
