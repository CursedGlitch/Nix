-- ───────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀▀ ▓░█ █▀▀ █▀▀ █▀▀
-- ▓▀  ▄▀▄ ▓▀  ▓░  ▀▀▓
-- ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀
-- ───────────────────────────────────────────────────────────────────────────────────────────────────

local vars = require("conf.vars")

hl.on("hyprland.start", function()
    -- ── Daemons & Services ──
    -- Wallpaper
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 0.5 && if [ -f " .. vars.home .. "/.cache/current_wallpaper ]; then awww img \"$(cat " .. vars.home .. "/.cache/current_wallpaper)\"; fi")
    -- UI & Notifications
    hl.exec_cmd("systemctl --user start dunst")

    -- ── Dock ──
    hl.exec_cmd(vars.scripts .. "/nwg-dock.sh")

    -- ── Clipboard ──
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)
