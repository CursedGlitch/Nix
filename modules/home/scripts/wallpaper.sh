#!/usr/bin/env bash
# ────────────────────────────────────────────────────────────────────────────────────────────────────
set -uo pipefail

WALLPAPER_DIR="${WALLPAPER_DIR:-$HOME/Pictures/Wallpapers}"
CACHE_FILE="${XDG_CACHE_HOME:-$HOME/.cache}/current_wallpaper"

SCRIPT_DIR="$(cd -- "$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")" && pwd)"
ROFI_THEME="${WALLPAPER_ROFI_THEME:-$SCRIPT_DIR/wallpaper-grid.rasi}"
if [ ! -f "$ROFI_THEME" ]; then
    ROFI_THEME="${XDG_CONFIG_HOME:-$HOME/.config}/wallpaper/wallpaper-grid.rasi"
fi

if [ "${1:-}" = "--restore" ]; then

    [ -s "$CACHE_FILE" ] || exit 0
    img="$(cat "$CACHE_FILE")"
elif [ -n "${1:-}" ]; then
    img="$1"
else
    if [ ! -d "$WALLPAPER_DIR" ]; then
        notify-send -u critical "Wallpaper" "No existe la carpeta: $WALLPAPER_DIR"
        exit 1
    fi

    rofi_args=(
        -dmenu -no-custom -show-icons
        -kb-row-up "Up,Alt+k"
        -kb-row-down "Down,Alt+j"
        -kb-row-left "Left,Control+Page_Up"
        -kb-row-right "Right,Control+Page_Down"
        -kb-move-char-back "Control+b"
        -kb-move-char-forward "Control+f"
    )
    if [ -f "$ROFI_THEME" ]; then
        rofi_args+=(-theme "$ROFI_THEME")
    else
        notify-send -u normal "Wallpaper" "No se encuentra el tema: $ROFI_THEME"
    fi

    selected="$(
        find "$WALLPAPER_DIR" -type f \
            \( -iname '*.jpg' -o -iname '*.png' -o -iname '*.jpeg' \) \
            -printf '%P\n' | sort | while IFS= read -r rel; do
            printf '%s\0icon\x1f%s\n' "$rel" "$WALLPAPER_DIR/$rel"
        done | rofi "${rofi_args[@]}"
    )" || exit 0

    [ -z "$selected" ] && exit 0
    img="$WALLPAPER_DIR/$selected"
fi

if [ ! -f "$img" ]; then
    notify-send -u critical "Wallpaper" "No se encuentra: $img"
    exit 1
fi

if ! awww query >/dev/null 2>&1; then
    awww-daemon &
    for ((attempt = 0; attempt < 50; attempt++)); do
        awww query >/dev/null 2>&1 && break
        sleep 0.1
    done
fi

if awww img "$img"; then
    mkdir -p "$(dirname "$CACHE_FILE")"
    printf '%s\n' "$img" >"$CACHE_FILE"
    notify-send " Wallpaper changed " " $(basename "$img")"
else
    notify-send -u critical "Wallpaper" "No se pudo aplicar: $img"
    exit 1
fi
