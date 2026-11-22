-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█    █▀▄ █▀█ █▀▀ █ █ █▀▓ █▀█ █▀█ █▀█ █▀▄
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓    █ ▓ █▀▓ ▀▀▓ █▀▓ ▓▀▄ █ ▓ █▀▓ ▓▀▄ █ ▓
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀    ▀▀  ▀ ▀ ▀▀▀ ▀ ▀ ▀▀  ▀▀▀ ▀ ▀ ▀ ▀ ▀▀ 
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local status_ok, alpha = pcall(require, "alpha")
if not status_ok then
  return
end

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

local nvim_config = vim.fn.expand("~/Nix/modules/home/dev/nvim/init.lua")
if vim.fn.filereadable(nvim_config) == 0 then
  nvim_config = vim.fn.stdpath("config") .. "/init.lua"
end

-- ── Quick Shortcut Buttons ──
dashboard.section.buttons.val = {
  dashboard.button("e", "  New File", "<cmd>ene<CR>"),
  dashboard.button("f", "  Find File", "<cmd>Telescope find_files<CR>"),
  dashboard.button("g", "  Live Grep", "<cmd>Telescope live_grep<CR>"),
  dashboard.button("r", "  Recent Files", "<cmd>Telescope oldfiles<CR>"),
  dashboard.button("c", "  Configuration", function()
    if vim.fn.filereadable(nvim_config) == 1 then
      vim.cmd.edit(vim.fn.fnameescape(nvim_config))
    else
      vim.notify("No se encontró el init.lua de la configuración", vim.log.levels.WARN)
    end
  end),
  dashboard.button("q", "  Quit", "<cmd>qa<CR>"),
}

-- ── Footer ──
dashboard.section.footer.val = "cursedglitch nix"
-- ── Initialize ──
alpha.setup(dashboard.opts)
