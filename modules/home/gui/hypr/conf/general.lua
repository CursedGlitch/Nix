-- ──────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀▀ █▀▀ █▀▄█ █▀▀ █▀█ █▀█ █  
-- ▓░█ ▓▀  █  ▓ ▓▀  ▓▀▄ █▀▓ ▓░ 
-- ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀
-- ──────────────────────────────────────────────────────────────────────────────────────────────────────

hl.on("hyprland.start", function()
    -- ── Daemons & Services ──
    -- Wallpaper 
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 0.5 && if [ -f $HOME/.cache/current_wallpaper ]; then awww img $(cat $HOME/.cache/current_wallpaper); fi")
    -- UI & Notifications
    hl.exec_cmd("waybar -c /home/crowy/Nix/modules/home/gui/waybar/config-hyprland.jsonc -s /home/crowy/Nix/modules/home/gui/waybar/style.css")
    hl.exec_cmd("dunst")
    hl.exec_cmd("nm-applet --indicator") 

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

hl.config({
    -- ── General Settings ──
    general = {
        gaps_in  = 5,
        gaps_out = 5,  
        border_size = 2,

        col = {
            -- Gradient border for active window
            active_border   = { colors = {"rgba(7aa2f7ee)", "rgba(bb9af7ee)"}, angle = 45 },
            -- Solid border for inactive windows
            inactive_border = "rgba(1a1b26aa)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "scrolling",
    },

    -- ── Scrolling Layout ──
    scrolling = {
        column_width = 0.5,
        direction = "right",
        fullscreen_on_one_column = true,

        follow_focus = true,
        focus_fit_method = 1,

        follow_min_visible = 0.4,
        wrap_focus = true,
        explicit_column_widths = "0.333, 0.5, 0.667, 1.0",
    },

    -- ── Dwindle Layout ──
    dwindle = {
        preserve_split = true,
    },

    -- ── Master Layout ──
    master = {
        new_status = "master",
    },

    -- ── Decoration ──
    decoration = {
        rounding       = 12,
        rounding_power = 2,
     -- Borders
        active_opacity   = 1.0,
        inactive_opacity = 0.85,
     -- Shadow
        shadow = {
            enabled      = true,
            range        = 6,
            render_power = 3,
            color        = "rgba(1a1b2666)",
        },
     -- Blur
        blur = {
            enabled   = true,
            size      = 4,
            passes    = 2,
            vibrancy  = 0.1696,
        },
    },

    -- ── Misc & System ──
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
    },
})
