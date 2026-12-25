-- ───────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█▀█ █▀█ █▀▄█ ▀█▀ ▀█▀ █▀█ █▀█ █▀▀
-- █   ▓ █ ▓ █  ▓  ▓░  ▓░ █ ▓ ▓▀▄ ▀▀▓
-- ▀   ▀ ▀▀▀ ▀  ▀ ▀▀▀  ▀  ▀▀▀ ▀ ▀ ▀▀▀
-- ───────────────────────────────────────────────────────────────────────────────────────────────────

-- ── Laptop ──
hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@59.99700",
    position = "0x0",
    scale    = 1
})

-- ── Workspaces ──
hl.workspace_rule({ workspace = "1", monitor = "eDP-1", default = true })
hl.workspace_rule({ workspace = "2", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "3", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "4", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "5", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "6", monitor = "eDP-1" })

-- ── Render (HDR) ──
hl.config({
    render = {
        cm_auto_hdr = true
    }
})
