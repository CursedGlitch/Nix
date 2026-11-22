-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█    ▀█▀ █▀▄█ ▀█▀ ▀█▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓     ▓░ █  ▓  ▓░  ▓░ 
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀    ▀▀▀ ▀  ▀ ▀▀▀  ▀
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

vim.loader.enable()
local config_path = vim.fn.stdpath("config")

-- Define an ordered list of modular configuration files to be loaded sequentially
local modules = {
  "options",      -- General Neovim settings and preferences
  "keymaps",      -- Global keybindings and shortcut mappings
  "oil",          -- File explorer configuration 
  "plugins",      -- Plugin manager 
  "lsp",          -- Language Server Protocol 
  "treesitter",   -- Syntax highlighting and parsing 
  "telescope",    -- Fuzzy finder and picker settings
  "lualine",      -- Statusline design & theme configuration
  "gitsigns",     -- Git integration and gutter signs 
  "dashboard",    -- Startup screen and welcome dashboard 
}

for _, module in ipairs(modules) do
  local path = config_path .. "/" .. module .. ".lua"
  if vim.uv.fs_stat(path) then
    local ok, err = pcall(dofile, path)
    if not ok then
      vim.notify(("nvim: %s.lua failed: %s"):format(module, err), vim.log.levels.ERROR)
    end
  end
end
