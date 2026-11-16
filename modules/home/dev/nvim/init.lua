-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█      ▀█▀ █▀▄█ ▀█▀ ▀█▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓       ▓░ █  ▓  ▓░  ▓░
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀      ▀▀▀ ▀  ▀ ▀▀▀  ▀ 
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
vim.loader.enable()

local config_path = vim.fn.stdpath("config")

local modules = {
  "options",
  "keymaps",
  "oil",
  "plugins",
  "lsp",
  "treesitter",
  "telescope",
  "lualine",
  "gitsigns",
  "dashboard",
}

for _, module in ipairs(modules) do
  local path = config_path .. "/" .. module .. ".lua"
  if vim.uv.fs_stat(path) then
    dofile(path)
  end
end
