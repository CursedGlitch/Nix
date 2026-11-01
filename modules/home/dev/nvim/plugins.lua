-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█ █▀▀      █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓ ▀▀▓      ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀      ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀
-- ──────────────────────────────────────────────────────────────────────────────────────────────────────── 

-- ── Colorscheme ── 
local tokyonight_status, tokyonight = pcall(require, "tokyonight")
if tokyonight_status then
  tokyonight.setup({ transparent = true })
  vim.cmd([[colorscheme tokyonight]])
end

-- ── Syntax Highlighting (Treesitter) ──
local ts_status, configs = pcall(require, "nvim-treesitter.configs")
if ts_status then
    configs.setup({
        ensure_installed = { "cpp", "c", "lua", "python", "javascript", "java", "rust", "nix" },
        highlight = { enable = true },
        indent = { enable = true },
    })
end

-- ── Indent Blankline ──
local ibl_status, ibl = pcall(require, "ibl")
if ibl_status then
    ibl.setup({
        indent = { char = "│", tab_char = "│" },
        scope = { enabled = true },
    })
end

-- ── Auto-pairs & Surround ──
local autopairs_status, autopairs = pcall(require, "nvim-autopairs")
if autopairs_status then autopairs.setup({}) end

local surround_status, surround = pcall(require, "nvim-surround")
if surround_status then surround.setup({}) end
