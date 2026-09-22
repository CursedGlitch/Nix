-- ======================================================================================================== 
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█      █ █ █▀▀ ▓ ▓ █▀█▀█ █▀█ █▀█ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓      ▓▀▄ ▓▀  ▀█▀ █   ▓ █▀▓ ▓▀  ▀▀▓
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀      ▀ ▀ ▀▀▀  ▀  ▀   ▀ ▀ ▀ ▀   ▀▀▀
-- ========================================================================================================

local map = vim.keymap.set

-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- File Saving <leader> + W
map("n", "<leader>w", ":w<CR>", { desc = "Save file" })

-- Fast Quit <leader> + Q
map("n", "<leader>q", ":q<CR>", { desc = "Quit" })

-- Clear Search Highlighting Escape
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Windows Navigation
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep (Search text)" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", { desc = "Recent files" })

-- Dashboard
map("n", "<leader>db", "<cmd>Alpha<CR>", { desc = "Open Dashboard" })

-- Bottom Terminal Toggle Alt + \
local function toggle_terminal()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].buftype == "terminal" then
            vim.api.nvim_win_close(win, true)
            return
        end
    end
    vim.cmd("botright split | terminal")
end

map("n", "<M-\\>", toggle_terminal, { desc = "Toggle terminal split", noremap = true, silent = true })
map("t", "<M-\\>", "<C-\\><C-n><C-w>c", { desc = "Close terminal split", noremap = true, silent = true })

-- Intelligent Multi-Language Compile & Run Alt + r
map("n", "<M-r>", function()
    vim.cmd("w") 
    local ft = vim.bo.filetype
    local file = vim.fn.expand("%:p")
    local filename = vim.fn.expand("%:t:r")
    local filepath = vim.fn.expand("%:p:h")
    local cmd = ""

    if ft == "java" then
        local has_pom = vim.fn.filereadable(filepath .. "/pom.xml") == 1
        local has_gradle = vim.fn.filereadable(filepath .. "/build.gradle") == 1 or vim.fn.filereadable(filepath .. "/build.gradle.kts") == 1
        
        if has_pom then
            cmd = "mvn compile exec:java"
        elseif has_gradle then
            cmd = "./gradlew run"
        else
            cmd = "javac " .. vim.fn.expand("%:t") .. " && java " .. filename
        end

    elseif ft == "cpp" then
        local has_make = vim.fn.filereadable(filepath .. "/Makefile") == 1
        if has_make then
            cmd = "make && ./main" 
        else
            cmd = "g++ -std=c++17 " .. vim.fn.expand("%:t") .. " -o " .. filename .. " && ./" .. filename
        end

    elseif ft == "rust" then
        local has_cargo = vim.fn.filereadable(filepath .. "/Cargo.toml") == 1
        if has_cargo then
            cmd = "cargo run"
        else
            cmd = "rustc " .. vim.fn.expand("%:t") .. " && ./" .. filename
        end

    elseif ft == "javascript" then
        cmd = "node " .. vim.fn.expand("%:t")

    elseif ft == "python" then
        cmd = "python3 " .. vim.fn.expand("%:t")
    else
        print("Lenguaje no soportado para ejecución automática.")
        return
    end

    -- Execute everything within the lower split at the correct path
    vim.cmd("botright split | terminal cd " .. filepath .. " && " .. cmd)
end, { desc = "Compile and Run Multi-language", noremap = true, silent = true })
