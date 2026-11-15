-- ──────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀▀ ▓░█ █▀▀ █▀▀ █▀▀
-- ▓▀  ▄▀▄ ▓▀  ▓░  ▀▀▓
-- ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀
-- ──────────────────────────────────────────────────────────────────────────────────────────────────────

hl.on("hyprland.start", function()
    -- ── Daemons & Services ──
    -- Wallpaper 
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 0.5 && if [ -f $HOME/.cache/current_wallpaper ]; then awww img $(cat $HOME/.cache/current_wallpaper); fi")
    -- UI & Notifications
    hl.exec_cmd("waybar -c /home/crow/Nix/modules/home/gui/waybar/config-hyprland.jsonc -s /home/crow/Nix/modules/home/gui/waybar/style.css")
    hl.exec_cmd("dunst")
    hl.exec_cmd("nm-applet --indicator") 

    -- ── Dock ──
    hl.exec_cmd("nwg-dock-hyprland -d -hd 0 -i 32 -a center -c 'rofi -show drun' -ico /home/crow/.config/nwg-dock-hyprland/launcher.svg")

    -- ── Clipboard ──
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- ── Security & Authentication ──
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    
    -- ── Keyring ──
    hl.exec_cmd("gnome-keyring-daemon --start --components=pkcs11,secrets,ssh")

    -- ── Environment ──
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE GNOME_KEYRING_CONTROL")
end)
