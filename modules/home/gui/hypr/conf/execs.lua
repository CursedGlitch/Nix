hl.on("hyprland.start", function()
    -- ── Daemons & Services ──
    -- Wallpaper 
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 0.5 && if [ -f $HOME/.cache/current_wallpaper ]; then awww img $(cat $HOME/.cache/current_wallpaper); fi")
    -- UI & Notifications
    hl.exec_cmd("waybar -c /home/crowy/Nix/modules/home/gui/waybar/config-hyprland.jsonc -s /home/crowy/Nix/modules/home/gui/waybar/style.css")
    hl.exec_cmd("dunst")
    hl.exec_cmd("nm-applet 

    -- ── Clipboard ──
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- ── Security & Authentication ──
    hl.exec_cmd("systemctl 
    
    -- ── Keyring ──
    hl.exec_cmd("gnome-keyring-daemon 

    -- ── Enviroment ──
    hl.exec_cmd("dbus-update-activation-environment 
end)
