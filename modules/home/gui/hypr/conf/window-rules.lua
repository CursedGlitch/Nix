-- Terminal & Utilities
hl.window_rule({ match = { class = "kitty" }, opacity = "0.85 override 0.85 override" })
hl.window_rule({ match = { class = "org.kde.dolphin" }, opacity = "0.85 override 0.85 override" })
hl.window_rule({ match = { class = "thunar" }, opacity = "0.85 override 0.85 override" })
hl.window_rule({ match = { class = "yazi" }, opacity = "0.85 override 0.85 override" })

-- Browsers & Office
hl.window_rule({ match = { class = "zen" }, workspace = "1 silent" })
hl.window_rule({ match = { class = "code" }, opacity = "0.90 override 0.85 override", workspace = "2 silent" })
hl.window_rule({ match = { class = "obsidian" }, opacity = "0.85 override 0.85 override", fullscreen = true })
hl.window_rule({ match = { class = "org.pwmt.zathura" }, opacity = "0.85 override 0.85 override" })
hl.window_rule({ match = { class = "qview" }, fullscreen = true })

-- Media & Communication
hl.window_rule({ match = { class = "Spotify" }, opacity = "0.85 override 0.85 override", workspace = "3 silent" })
hl.window_rule({ match = { class = "discord" }, opacity = "0.85 override 0.85 override", workspace = "6 silent" })
hl.window_rule({ match = { class = "org.telegram.desktop" }, opacity = "0.85 override 0.85 override", workspace = "5 silent" })
hl.window_rule({ match = { class = "signal" }, opacity = "0.85 override 0.85 override", workspace = "5 silent" })

-- Gaming & Downloads
hl.window_rule({ match = { class = "steam" }, opacity = "0.85 override 0.85 override", workspace = "4 silent" })
hl.window_rule({ match = { class = "osu!" }, workspace = "4 silent" })
hl.window_rule({ match = { class = "qbittorrent" }, opacity = "0.85 override 0.85 override" })

-- System Pop-ups
local popups = {
    "float-btop",
    "float-calcurse",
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

-- ==========================================
-- REGLAS DEL TEMPLATE ORIGINAL (útiles para ti)
-- ==========================================

-- Ignorar peticiones de maximizar
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Arreglar arrastre de ventanas XWayland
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

-- ==========================================
-- LAYER RULES
-- ==========================================
hl.layer_rule({ match = { namespace = "rofi" }, blur = true, ignore_alpha = 0 })
