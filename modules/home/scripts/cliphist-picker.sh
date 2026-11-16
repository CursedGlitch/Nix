#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────────────
set -uo pipefail

dir="${XDG_RUNTIME_DIR:-/tmp}/cliphist-picker"
mkdir -p "$dir"

selected=$(
  cliphist list |
    fzf --delimiter='\t' \
      --with-nth='2..' \
      --no-sort \
      --exact \
      --print-query \
      --prompt='Cliphist > ' \
      --preview="cliphist-preview {1}" \
      --preview-window='right,60%,border-left,wrap' \
      --bind 'enter:accept-or-print-query'
) || exit 0

[[ -z ${selected:-} ]] && exit 0

query=$(printf '%s\n' "$selected" | sed -n '1p')
line=$(printf '%s\n' "$selected" | sed -n '2p')

if [[ ${query,,} == clear ]]; then
  cliphist wipe
  rm -rf "$dir"
  command -v notify-send >/dev/null 2>&1 &&
    notify-send -a Portapapeles 'Cleared'
  exit 0
fi

[[ -z $line ]] && exit 0
id=${line%%$'\t'*}
tmp="$dir/$id"

cliphist decode "$id" >"$tmp" || exit 1
mime=$(file -b --mime-type "$tmp")

if [[ $mime == image/* ]]; then
  wl-copy --type "$mime" <"$tmp"
else
  wl-copy <"$tmp"
fi
