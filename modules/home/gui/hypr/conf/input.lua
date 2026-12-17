-- ───────────────────────────────────────────────────────────────────────────────────────────────────
-- ▀█▀ █▀▄█ █▀█ █ █ ▀█▀ █▀▀
--  ▓░ █  ▓ ▓▀  █ ▓  ▓░ ▀▀▓
-- ▀▀▀ ▀  ▀ ▀   ▀▀▀  ▀  ▀▀▀
-- ───────────────────────────────────────────────────────────────────────────────────────────────────

local vars = require("conf.vars")

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = vars.kb_variant,
        kb_model   = "pc105",
        follow_mouse = 1,
        sensitivity = 0,
        accel_profile = "flat",

        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
            disable_while_typing = true,
        },
    },
})
