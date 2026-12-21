#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CACHE_BASE="${XDG_RUNTIME_DIR:-/tmp}/cliphist-picker"

notify() { notify-send "$@" >/dev/null 2>&1 || true; }

for bin in cliphist fzf wl-copy file; do
    command -v "$bin" >/dev/null 2>&1 ||
        {
            notify -u critical "Cliphist" "Falta '$bin' en el PATH"
            exit 1
        }
done

mkdir -p "$CACHE_BASE"
find "$CACHE_BASE" -mindepth 1 -maxdepth 1 -type d -mmin +60 -exec rm -rf {} + 2>/dev/null

dir="$(mktemp -d "$CACHE_BASE/run.XXXXXX")"
export CLIPHIST_CACHE_DIR="$dir"
trap 'rm -rf "$dir"' EXIT

if [ -z "$(cliphist list)" ]; then
    notify "Cliphist" "Empty"
    exit 0
fi

selected="$(
    cliphist list |
        fzf --delimiter='\t' \
            --with-nth='2..' \
            --no-sort \
            --exact \
            --layout=reverse \
            --print-query \
            --prompt='Cliphist > ' \
            --preview="$SCRIPT_DIR/cliphist-preview.sh {1}" \
            --preview-window='right,60%,border-left,wrap' \
            --bind 'enter:accept-or-print-query'
)" || exit 0

[[ -z ${selected:-} ]] && exit 0

query=$(printf '%s\n' "$selected" | sed -n '1p')
line=$(printf '%s\n' "$selected" | sed -n '2p')

if [[ ${query,,} == clear ]]; then
    cliphist wipe
    notify -a Portapapeles "Cliphist" "Empty"
    exit 0
fi

[[ -z $line ]] && exit 0

id=${line%%$'\t'*}
[[ $id =~ ^[0-9]+$ ]] || exit 0
tmp="$dir/$id"

if ! cliphist decode "$id" >"$tmp" 2>/dev/null; then
    notify -u critical "Cliphist" "???? $id"
    exit 1
fi

mime=$(file -b --mime-type "$tmp")

# wl-copy se queda en segundo plano sirviendo el portapapeles. Si hereda la
# terminal, kitty no cierra la ventana (close_on_child_death no). Le quitamos
# stdout/stderr para que no retenga el pty.
if [[ $mime == image/* ]]; then
    wl-copy --type "$mime" <"$tmp" >/dev/null 2>&1
else
    wl-copy <"$tmp" >/dev/null 2>&1
fi
