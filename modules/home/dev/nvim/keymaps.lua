-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█    █ █ █▀▀ ▓ ▓ █▀█▀█ █▀█ █▀█ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓    ▓▀▄ ▓▀  ▀█▀ █   ▓ █▀▓ ▓▀  ▀▀▓
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀    ▀ ▀ ▀▀▀  ▀  ▀   ▀ ▀ ▀ ▀   ▀▀▀ 
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- ── Files & buffers ──
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete buffer" })
map("n", "<Tab>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- ── Windows Navigation & Resizing ──
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })

-- ── Move lines / blocks in Visual Mode ──
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- ── Telescope Fuzzy Finder ──
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })
map("n", "<leader>fw", "<cmd>Telescope grep_string<CR>", { desc = "Grep word under cursor" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", { desc = "Recent files" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Help tags" })
map("n", "<leader>fk", "<cmd>Telescope keymaps<CR>", { desc = "Keymaps" })
map("n", "<leader>fd", "<cmd>Telescope diagnostics<CR>", { desc = "Diagnostics" })
map("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Document symbols" })

-- ── File Explorer ──
map("n", "<leader>E", "<cmd>Neotree toggle<CR>", { desc = "Toggle Neo-tree" })

-- ── Flash Motion ──
map({ "n", "x", "o" }, "s", function()
  require("flash").jump()
end, { desc = "Flash jump" })
map({ "n", "x", "o" }, "S", function()
  require("flash").treesitter()
end, { desc = "Flash treesitter" })

-- ── Treesj ──
map("n", "<leader>j", function()
  require("treesj").toggle()
end, { desc = "Toggle split/join block" })

-- ── Trouble Diagnostics & Quickfix ──
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Diagnostics (Trouble)" })
map("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", { desc = "Buffer diagnostics" })
map("n", "<leader>xs", "<cmd>Trouble symbols toggle focus=false<CR>", { desc = "Symbols (Trouble)" })
map("n", "<leader>xq", "<cmd>Trouble qflist toggle<CR>", { desc = "Quickfix list" })
map("n", "<leader>xl", "<cmd>Trouble loclist toggle<CR>", { desc = "Location list" })

-- ── Aerial Code Outline ──
map("n", "<leader>o", "<cmd>AerialToggle<CR>", { desc = "Toggle code outline" })

-- ── Code Formatting Keymaps & User Command ──
map({ "n", "v" }, "<leader>cf", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer/selection" })

vim.api.nvim_create_user_command("Format", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })

-- ── Search & Replace ──
map("n", "<leader>sr", "<cmd>GrugFar<CR>", { desc = "Search and replace in project" })

-- ── Diagnostics Floating & Navigation ──
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "[d", function()
  vim.diagnostic.jump({ count = -1 })
end, { desc = "Previous diagnostic" })
map("n", "]d", function()
  vim.diagnostic.jump({ count = 1 })
end, { desc = "Next diagnostic" })

-- ── Dashboard ──
map("n", "<leader>db", "<cmd>Alpha<CR>", { desc = "Open dashboard" })

-- ── Terminal Integration ──
map("t", "<M-\\>", "<C-\\><C-n><cmd>ToggleTerm<CR>", { desc = "Toggle terminal" }) 

-- ── Compile & Run Current File Function ──
local function run_current_file()
  if vim.api.nvim_buf_get_name(0) == "" then
    vim.notify("Guarda el buffer antes de ejecutarlo", vim.log.levels.WARN)
    return
  end

  vim.cmd.write()
  -- Extract file attributes and path details from the current buffer
  local ft = vim.bo.filetype
  local file = vim.fn.expand("%:t")
  local name = vim.fn.expand("%:t:r")
  local dir = vim.fn.expand("%:p:h")
  -- Check if a specific configuration/build file exists in the directory
  local function exists(path)
    return vim.fn.filereadable(dir .. "/" .. path) == 1
  end
  -- Generate standard compilation output binary name and execute command
  local function out(bin)
    return " -o " .. vim.fn.shellescape(bin) .. " && ./" .. vim.fn.shellescape(bin)
  end

  local cmd
  if ft == "java" then
    if exists("pom.xml") then
      cmd = "mvn -q compile exec:java"
    elseif exists("build.gradle") or exists("build.gradle.kts") then
      cmd = "./gradlew run"
    else
      cmd = "javac " .. vim.fn.shellescape(file) .. " && java " .. vim.fn.shellescape(name)
    end
  elseif ft == "c" then
    cmd = exists("Makefile") and ("make && ./" .. vim.fn.shellescape(name))
      or ("gcc -std=c17 -Wall -Wextra " .. vim.fn.shellescape(file) .. out(name))
  elseif ft == "cpp" then
    cmd = exists("Makefile") and ("make && ./" .. vim.fn.shellescape(name))
      or ("g++ -std=c++17 -Wall -Wextra " .. vim.fn.shellescape(file) .. out(name))
  elseif ft == "rust" then
    cmd = exists("Cargo.toml") and "cargo run" or ("rustc " .. vim.fn.shellescape(file) .. out(name))
  elseif ft == "go" then
    cmd = exists("go.mod") and "go run ." or ("go run " .. vim.fn.shellescape(file))
  elseif ft == "javascript" then
    cmd = "node " .. vim.fn.shellescape(file)
  elseif ft == "python" then
    cmd = "python3 " .. vim.fn.shellescape(file)
  elseif ft == "sh" or ft == "bash" then
    cmd = "bash " .. vim.fn.shellescape(file)
  elseif ft == "php" then
    cmd = "php " .. vim.fn.shellescape(file)
  else
    vim.notify("Lenguaje no soportado para ejecución: " .. ft, vim.log.levels.WARN)
    return
  end

  local ok, toggleterm = pcall(require, "toggleterm")
  if ok then
    toggleterm.exec(cmd, 1, 15, dir, "horizontal", "run")
  else
    vim.cmd("botright split")
    vim.cmd("terminal " .. cmd)
  end
end

map("n", "<M-r>", run_current_file, { desc = "Compile and run current file" })
