-- ────────────────────────────────────────────────────────────────────────────────────────────────
-- █   █ ▀█▀ █▀▄█ █▀▄ █▀█ █   █    █▀█ █ █ █   █▀▀ █▀▀
-- █ █ ▓  ▓░ █  ▓ █ ▓ █ ▓ █ █ ▓    ▓▀▄ █ ▓ ▓░  ▓▀  ▀▀▓
-- ▀▀▀▀▀ ▀▀▀ ▀  ▀ ▀▀  ▀▀▀ ▀▀▀▀▀    ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀
-- ────────────────────────────────────────────────────────────────────────────────────────────────

-- ── Terminal ──
hl.window_rule({ match = { class = "com.mitchellh.ghostty" }, opacity = "0.90 override 0.85 override" })
hl.window_rule({ match = { class = "kitty" }, opacity = "0.90 override 0.85 override" })

-- ── File Manager ──
-- GUI
hl.window_rule({ match = { class = "hyprfm" }, opacity = "0.90 override 0.85 override" })
hl.window_rule({ match = { class = "thunar" }, opacity = "0.90 override 0.85 override" })

-- ── Browsers ──
hl.window_rule({ match = { class = "zen" }, workspace = "1 silent" })
hl.window_rule({ match = { class = "helium" }, opacity = "0.90 override 0.85 override", workspace = "1 silent" })

-- ── Development ──
hl.window_rule({ match = { class = "code" }, opacity = "0.90 override 0.85 override", workspace = "2 silent" })
hl.window_rule({ match = { class = "Godot" }, opacity = "0.90 override 0.85 override", workspace = "2 silent" })
hl.window_rule({ match = { class = "dev.warp.Warp" }, opacity = "0.90 override 0.85 override", workspace = "2 silent" })
hl.window_rule({ match = { class = "^[Bb]runo$" }, opacity = "0.90 override 0.85 override", workspace = "2 silent" })
hl.window_rule({ match = { class = "^(dev\\.zed\\.Zed|zed|Zed)$" }, opacity = "0.90 override 0.85 override", workspace = "2 silent" })

-- ── Office ──
hl.window_rule({ match = { class = "obsidian" }, opacity = "0.90 override 0.85 override", fullscreen = true })
hl.window_rule({ match = { class = "org.pwmt.zathura" }, opacity = "0.90 override 0.85 override" })
hl.window_rule({ match = { class = "qview" }, fullscreen = true })

-- ── Music ──
hl.window_rule({ match = { class = "spotify" }, opacity = "0.90 override 0.85 override", workspace = "3 silent" })

-- ── Communication ──
-- Video
hl.window_rule({ match = { class = "discord" }, opacity = "0.90 override 0.85 override", workspace = "6 silent" })
hl.window_rule({ match = { class = "^(Vesktop|vesktop)$" }, opacity = "0.90 override 0.85 override", workspace = "6 silent" })
hl.window_rule({ match = { class = "zoom" }, opacity = "0.90 override 0.85 override", workspace = "6 silent" })
-- Chat
hl.window_rule({ match = { class = "org.telegram.desktop" }, opacity = "0.90 override 0.85 override", workspace = "5 silent" })
hl.window_rule({ match = { class = "signal" }, opacity = "0.90 override 0.85 override", workspace = "5 silent" })
hl.window_rule({ match = { class = "thunderbird" }, opacity = "0.90 override 0.85 override", workspace = "5 silent" })

-- ── Gaming ──
hl.window_rule({ match = { class = "steam" }, opacity = "0.90 override 0.85 override", workspace = "4 silent" })
hl.window_rule({ match = { class = "osu!" }, workspace = "4 silent" })
hl.window_rule({ match = { class = "eden" }, opacity = "0.90 override 0.85 override", workspace = "4 silent" })

-- ── Downloads ──
hl.window_rule({ match = { class = "qbittorrent" }, opacity = "0.90 override 0.85 override" })

-- System Pop-ups
local popups = {
    "float-btop",
    "float-calcure",
    "float-impala",
    "float-bluetui",
    "cliphist-popup",
}
for _, class in ipairs(popups) do
    hl.window_rule({
        match = { class = class },
        float = true,
        center = true,
        size = "1200 700",
        opacity = "0.85 override 0.90 override",
    })
end

-- ── System & Layer Rules ──
-- Ignore maximize events
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
-- Fix XWayland window dragging
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})
-- ── Blur de capas (layer-shell) ──
hl.layer_rule({ match = { namespace = "rofi" }, blur = true, ignore_alpha = 0.1 })
hl.layer_rule({ match = { namespace = "waybar" }, blur = true, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "logout_dialog" }, blur = true, ignore_alpha = 0.5 })
