-- ========================================================================================================
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█      ▀█▀ █▀█ █▀▀ █▀▀ █▀▀ ▀█▀ ▀█▀ ▀█▀ █▀▀ █▀█
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓       ▓░ ▓▀▄ ▓▀  ▓▀  ▀▀▓  ▓░  ▓░  ▓░ ▓▀  ▓▀▄
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀       ▀  ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀  ▀   ▀  ▀▀▀ ▀ ▀
-- ========================================================================================================

local status_ok, configs = pcall(require, "nvim-treesitter.configs")
if not status_ok then return end

-- Configure Treesitter
configs.setup({
    ensure_installed = { "lua", "python", "javascript", "typescript", "c", "cpp", "java", "rust", "nix" },
    highlight = { enable = true },
    indent = { enable = true },
})
