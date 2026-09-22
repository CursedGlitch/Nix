-- ======================================================================================================== 
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█      █▀█ █▀█ ▀█▀ ▀█▀ █▀█ █▀▄█ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓      █ ▓ ▓▀   ▓░  ▓░ █ ▓ █  ▓ ▀▀▓
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀      ▀▀▀ ▀    ▀  ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀
-- ======================================================================================================== 

local opt = vim.opt

-- Basic editor interface settings
opt.number = true              -- Show absolute line numbers on the current line
opt.relativenumber = true      -- Show relative line numbers for easier movement
opt.expandtab = true           -- Convert tabs to spaces
opt.shiftwidth = 2             -- Set the number of spaces inserted for each indentation level
opt.tabstop = 2                -- Set the number of spaces that a <Tab> counts for
opt.smartindent = true         -- Enable smart auto-indenting for new lines
opt.termguicolors = true       -- Enable 24-bit RGB color support in the terminal UI
opt.mouse = "a"                -- Enable mouse support across all modes

-- Advanced editor behavior and performance settings
opt.cursorline = true          -- Highlight the screen line under the cursor
opt.clipboard = "unnamedplus"  -- Sync Neovim yank clipboard with the system clipboard
opt.ignorecase = true          -- Ignore case in search patterns
opt.smartcase = true           -- Override ignorecase if search pattern contains uppercase letters
opt.undofile = true            -- Enable persistent undo history across sessions
opt.signcolumn = "yes"         -- Always show the sign column to prevent text shifting
opt.updatetime = 250           -- Decrease update time for faster swap file writes and diagnostic triggers
opt.timeoutlen = 300           -- Set time to wait for a mapped sequence to complete in milliseconds

-- Custom blinking cursor style and shape configurations                    
opt.guicursor = "n-v-c:ver25-blinkon250-blinkoff250,i-ci-ve:ver25-blinkon250-blinkoff250,r-cr:hor20,o:hor50"

-- Tokyonight Theme
vim.cmd([[colorscheme tokyonight]])
