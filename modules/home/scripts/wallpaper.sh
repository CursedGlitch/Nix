#!/usr/bin/env bash

WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

ROFI_THEME="$HOME/Nix/modules/home/scripts/wallpaper-grid.rasi"

if [ -n "$1" ]; then
    img="$1"
else
    selected=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" \) | while>
        echo -en "$(basename "$file")\0icon\x1f$file\n"
    done | rofi -dmenu -theme "$ROFI_THEME" -show-icons)

    [ -z "$selected" ] && exit 0
    img="$WALLPAPER_DIR/$selected"
fi

if [ ! -f "$img" ]; then
    notify-send "Error" " ???: $img"
    exit 1
fi

if ! pgrep -x "awww-daemon" > /dev/null; then
    awww-daemon &
    sleep 0.2
fi

awww img "$img"

if [ $? -eq 0 ]; then
    notify-send "Wallpaper" "✅ $(basename "$img") "
else
    notify-send "Error" "No se pudo aplicar el wallpaper con awww"
fi
