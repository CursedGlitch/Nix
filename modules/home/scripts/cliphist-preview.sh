#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────────────
set -uo pipefail

id=${1:?falta el id de cliphist}

dir="${XDG_RUNTIME_DIR:-/tmp}/cliphist-picker"
mkdir -p "$dir"
tmp="$dir/$id"

if [[ ! -s $tmp ]]; then
  cliphist decode "$id" >"$tmp" 2>/dev/null || {
    echo "No se pudo leer esta entrada"
    exit 0
  }
fi

mime=$(file -b --mime-type "$tmp")
cols=${FZF_PREVIEW_COLUMNS:-60}
lines=${FZF_PREVIEW_LINES:-30}
dim="${cols}x${lines}"

case $mime in
  image/*)
    if [[ -n ${KITTY_WINDOW_ID:-}${GHOSTTY_RESOURCES_DIR:-} ]] && command -v kitten >/dev/null 2>&1; then
      kitten icat --clear --transfer-mode=memory --unicode-placeholder --stdin=no \
        --scale-up=yes --place="${dim}@0x0" "$tmp" | sed '$d' | sed $'$s/$/\e[m/' || true
    elif command -v chafa >/dev/null 2>&1; then
      chafa --format=symbols --animate=off --size="$dim" "$tmp"
    else
      echo "Imagen: $mime"
      echo "Tamaño: $(du -h "$tmp" | cut -f1)"
    fi
    ;;
  text/* | application/json | application/xml | application/javascript)
    head -c 4000 "$tmp"
    ;;
  *)
    echo "Tipo: $mime"
    echo "Tamaño: $(du -h "$tmp" | cut -f1)"
    ;;
esac
