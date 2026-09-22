-- ======================================================================================================== 
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█      █   █ █ █▀█ █   ▀█▀ █▀▄█ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓      ▓░  █ ▓ █▀▓ ▓░   ▓░ █  ▓ ▓▀ 
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀      ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀
-- ======================================================================================================== 

local status_ok, lualine = pcall(require, "lualine")
if not status_ok then return end

-- Configure Lualine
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
            { function() return "  crow" end, color = { fg = "#7aa2f7" } },
            { function() return os.date("%I:%M %p") end, icon = "󱑂", color = { fg = "#9ece6a" } },
        },
    },
})
