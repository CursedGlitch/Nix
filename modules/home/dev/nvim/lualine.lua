-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█    █   █ █ █▀█ █   ▀█▀ █▀▄█ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓    ▓░  █ ▓ █▀▓ ▓░   ▓░ █  ▓ ▓▀
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀    ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local status_ok, lualine = pcall(require, "lualine")
if not status_ok then
  return
end

local palette = dofile(vim.fn.stdpath("config") .. "/palette.lua")

-- ── Initialize ──
lualine.setup({
  options = {
    theme = "tokyonight",
    component_separators = { left = "", right = "" },
    section_separators = { left = "", right = "" },
    disabled_filetypes = {
      statusline = { "alpha" },
    },
  },
  sections = {
    lualine_x = {
      "encoding",
      "fileformat",
      "filetype",
      {
        -- Custom inline text component
        function()
          return " crow"
        end,
        color = { fg = palette.blue },
      },
      {
        -- Custom inline clock component
        function()
          return os.date("%I:%M %p")
        end,
        icon = "󰥔",
        color = { fg = palette.green },
      },
    },
  },

  extensions = { "aerial", "man", "neo-tree", "oil", "quickfix", "toggleterm", "trouble" },
})
