-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█    █   █ █ █▀█ █   ▀█▀ █▀▄█ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓    ▓░  █ ▓ █▀▓ ▓░   ▓░ █  ▓ ▓▀
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀    ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local status_ok, lualine = pcall(require, "lualine")
if not status_ok then
  return
end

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
        color = { fg = "#7aa2f7" },             
      },
      {
        -- Custom inline clock component 
        function()
          return os.date("%I:%M %p")
        end,
        icon = "󰥔",                                
        color = { fg = "#9ece6a" },               
      },
    },
  },
 
  extensions = { "aerial", "man", "neo-tree", "oil", "quickfix", "toggleterm", "trouble" },
})
