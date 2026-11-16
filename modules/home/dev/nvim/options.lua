-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█    █▀█ █▀█ ▀█▀ ▀█▀ █▀█ █▀▄█ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓    █ ▓ ▓▀   ▓░  ▓░ █ ▓ █  ▓ ▀▀▓
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀    ▀▀▀ ▀    ▀  ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local opt = vim.opt

-- ── Interface ──
opt.number = true             
opt.relativenumber = true      
opt.numberwidth = 4
opt.signcolumn = "yes"         
opt.cursorline = true          
opt.laststatus = 3             
opt.showmode = false           
opt.wrap = false               
opt.scrolloff = 8              
opt.sidescrolloff = 8
opt.colorcolumn = "100"        
opt.list = true
opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣" } 
opt.fillchars = { eob = " " } 
opt.winborder = "rounded"      
opt.pumheight = 10             
opt.termguicolors = true
opt.mouse = "a"
opt.splitright = true          
opt.splitbelow = true          

-- ── Indentation ──
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftround = true        
opt.smartindent = true
opt.breakindent = true

-- ── Search ──
opt.ignorecase = true
opt.smartcase = true           
opt.inccommand = "split"       

-- ── Files & editing ──
opt.clipboard = "unnamedplus"
opt.undofile = true            
opt.updatetime = 250
opt.timeoutlen = 300
opt.confirm = true             
opt.fileencoding = "utf-8"
opt.completeopt = { "menuone", "noselect", "noinsert" } 

-- ── Cursor ──
opt.guicursor = "n-v-c:ver25-blinkon250-blinkoff250,i-ci-ve:ver25-blinkon250-blinkoff250,r-cr:hor20,o:hor50"
