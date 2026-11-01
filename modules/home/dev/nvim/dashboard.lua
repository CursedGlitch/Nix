-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█      █▀▄ █▀█ █▀▀ █ █ █▀▓ █▀█ █▀█ █▀█ █▀▄
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓      █ ▓ █▀▓ ▀▀▓ █▀▓ ▓▀▄ █ ▓ █▀▓ ▓▀▄ █ ▓
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀      ▀▀  ▀ ▀ ▀▀▀ ▀ ▀ ▀▀  ▀▀▀ ▀ ▀ ▀ ▀ ▀▀ 
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local status_ok, alpha = pcall(require, "alpha")
if not status_ok then return end

-- ── Load ──
local dashboard = require("alpha.themes.dashboard")

-- ── Custom ASCII Art ──
dashboard.section.header.val = {
    "   ██████╗██████╗  ██████╗ ██╗    ██╗",
    "  ██╔════╝██╔══██╗██╔═══██╗██║    ██║",
    "  ██║     ██████╔╝██║   ██║██║ █╗ ██║",
    "  ██║     ██╔══██╗██║   ██║██║███╗██║",
    "  ╚██████╗██║  ██║╚██████╔╝╚███╔███╔╝",
    "   ╚═════╝╚═╝  ╚═╝ ╚═════╝  ╚══╝╚══╝ ",
}

-- ── Quick Shortcut Buttons ──
dashboard.section.buttons.val = {
    dashboard.button("e", "  New File", ":ene <CR>"),
    dashboard.button("f", "󰱼  Find File", ":Telescope find_files<CR>"),
    dashboard.button("r", "  Recent Files", ":Telescope oldfiles<CR>"),
    dashboard.button("s", "  Configuration", ":e $MYVIMRC<CR>"),
    dashboard.button("q", "󰗼  Quit", ":qa<CR>"),
}

-- ── Footer ──
dashboard.section.footer.val = "cursedglitch nix"

-- ── Initialize ──
alpha.setup(dashboard.opts)
