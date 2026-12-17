#!/usr/bin/env bash

set -u

DOCK_ICON="$HOME/.config/nwg-dock-hyprland/launcher.svg"

if ! command -v nwg-dock-hyprland >/dev/null 2>&1; then
    echo "nwg-dock-hyprland no está en PATH" >&2
    exit 1
fi

while true; do
    if ! pgrep -f '^nwg-dock-hyprland' >/dev/null 2>&1; then
        nwg-dock-hyprland -d -f -hd 0 -i 32 -a center \
            -c "rofi -show drun" \
            -ico "$DOCK_ICON"
    fi
    sleep 2
done
