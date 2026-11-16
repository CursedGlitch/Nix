-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█    ▀█▀ █▀█ █▀▀ █▀▀ █▀▀ ▀█▀ ▀█▀ ▀█▀ █▀▀ █▀█
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓     ▓░ ▓▀▄ ▓▀  ▓▀  ▀▀▓  ▓░  ▓░  ▓░ ▓▀  ▓▀▄
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀     ▀  ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀  ▀   ▀  ▀▀▀ ▀ ▀
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local status_ok, configs = pcall(require, "nvim-treesitter.configs")
if not status_ok then return end

-- Single source of truth for treesitter 
configs.setup({
  ensure_installed = {
    "lua",
    "python",
    "javascript",
    "typescript",
    "tsx",
    "json",
    "yaml",
    "html",
    "css",
    "c",
    "cpp",
    "java",
    "rust",
    "go",
    "nix",
    "markdown",
    "markdown_inline",
    "bash",
    "vim",
    "vimdoc",
  },
  auto_install = false,
  highlight = { enable = true },
  indent = { enable = true },
})
