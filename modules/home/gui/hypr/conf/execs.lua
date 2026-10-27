hl.on("hyprland.start", function()
    -- Daemons & Background Services
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 0.5 && if [ -f $HOME/.cache/current_wallpaper ]; then awww img $(cat $HOME/.cache/current_wallpaper); fi")
    hl.exec_cmd("waybar -c /home/crow/Nix/modules/home/gui/waybar/config-hyprland.jsonc -s /home/crow/Nix/modules/home/gui/waybar/style.css")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("dunst")
    
    -- Clipboard History Daemons
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    
    -- Authentication Agent (Polkit)
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    
    -- Keyring & Environment for Portals
    hl.exec_cmd("gnome-keyring-daemon --start --components=pkcs11,secrets,ssh")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE GNOME_KEYRING_CONTROL")
end)
