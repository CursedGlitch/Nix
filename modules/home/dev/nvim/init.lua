-- ========================================================================================================
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█      ▀█▀ █▀▄█ ▀█▀ ▀█▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓       ▓░ █  ▓  ▓░  ▓░
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀      ▀▀▀ ▀  ▀ ▀▀▀  ▀ 
-- ========================================================================================================

local config_path = vim.fn.stdpath("config")

-- ==========================
-- IMPORT
-- ==========================
dofile(config_path .. "/options.lua")
dofile(config_path .. "/keymaps.lua")
dofile(config_path .. "/plugins.lua")
dofile(config_path .. "/lsp.lua")
dofile(config_path .. "/dashboard.lua")
dofile(config_path .. "/treesitter.lua")
dofile(config_path .. "/telescope.lua")
dofile(config_path .. "/lualine.lua")
dofile(config_path .. "/gitsigns.lua")
dofile(config_path .. "/oil.lua")
