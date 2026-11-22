#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

id=${1:?falta el id de cliphist}
[[ $id =~ ^[0-9]+$ ]] || {
    echo "Id no válido: $id"
    exit 0
}

dir="${CLIPHIST_CACHE_DIR:-${XDG_RUNTIME_DIR:-/tmp}/cliphist-picker}"
mkdir -p "$dir"
tmp="$dir/$id"

if [[ ! -s $tmp ]]; then
    if ! cliphist decode "$id" >"$tmp" 2>/dev/null; then
        rm -f "$tmp"
        echo "No se pudo leer esta entrada"
        exit 0
    fi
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
text/* | application/json | application/xml | application/javascript | application/yaml | application/toml)
    head -c 4000 -- "$tmp" |
        sed -e $'s/\x1b\\[[0-9;?]*[a-zA-Z]//g' -e $'s/\x1b\\][^\x07]*\x07//g' |
        tr -d '\000-\010\013\014\016-\037'
    ;;
*)
    echo "Tipo: $mime"
    echo "Tamaño: $(du -h "$tmp" | cut -f1)"
    ;;
esac 
