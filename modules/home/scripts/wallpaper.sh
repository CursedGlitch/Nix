#!/usr/bin/env bash

WALLPAPER_DIR="$HOME/Pictures/Wallpapers"
ROFI_THEME="$HOME/Nix/modules/home/scripts/wallpaper-grid.rasi"
CACHE_FILE="$HOME/.cache/current_wallpaper" 

if [ -n "$1" ]; then
    img="$1"
else
    selected=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" \) | sort | while IFS= read -r file; do
        printf "%s\0icon\x1f%s\n" "$(basename "$file")" "$file"
    done | rofi -dmenu -theme "$ROFI_THEME" -show-icons)

    [ -z "$selected" ] && exit 0
    img="$WALLPAPER_DIR/$selected"
fi

if [ ! -f "$img" ]; then
    notify-send "Error" "No se encuentra: $img"
    exit 1
fi

if ! pgrep -x "awww-daemon" > /dev/null; then
    awww-daemon &
    sleep 0.2
fi

awww img "$img"

if [ $? -eq 0 ]; then
    echo "$img" > "$CACHE_FILE" 
    notify-send "Wallpaper" "✅ $(basename "$img") applied"
else
    notify-send "Error"
fi
