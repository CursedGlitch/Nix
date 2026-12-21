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
    hl.exec_cmd([[
        i=0
        while [ "$i" -lt 50 ] && ! awww query >/dev/null 2>&1; do
            i=$((i + 1))
            sleep 0.1
        done
        cache="${XDG_CACHE_HOME:-$HOME/.cache}/current_wallpaper"
        if [ -s "$cache" ]; then
            img="$(cat "$cache")"
            [ -f "$img" ] && awww img "$img"
        fi
    ]])

    -- ── Dock ──
    hl.exec_cmd(vars.scripts .. "/quickshell-dock.sh")

    -- ── Clipboard ──
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)
