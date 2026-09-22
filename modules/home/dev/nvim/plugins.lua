-- ======================================================================================================== 
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█ █▀▀      █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓ ▀▀▓      ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀      ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀
-- ======================================================================================================== 

local status_ok, _ = pcall(require, "lazy") 

-- Colorscheme 
require("tokyonight").setup({
  transparent = true, -- Habilita el fondo transparente
})
vim.cmd([[colorscheme tokyonight]])

-- Startup Dashboard 
local alpha_status, alpha = pcall(require, "alpha")
if alpha_status then
    alpha.setup(require("alpha.themes.dashboard").config)
end

-- File Explorer 
local neotree_status, _ = pcall(require, "neo-tree")
if neotree_status then
    vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { desc = "Toggle Neo-tree" })
end

-- Fuzzy Finder 
local telescope_status, builtin = pcall(require, "telescope.builtin")
if telescope_status then
    vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
    vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
    vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
end

-- Syntax Highlighting
local treesitter_status, configs = pcall(require, "nvim-treesitter.configs")
if treesitter_status then
    configs.setup({
        ensure_installed = { "cpp", "c", "lua", "python", "javascript", "java" }, 
        highlight = { enable = true },
        indent = { enable = true },
    })
end

-- Auto-pairs & Surround 
local autopairs_status, autopairs = pcall(require, "nvim-autopairs")
if autopairs_status then
    autopairs.setup({})
end

local surround_status, surround = pcall(require, "nvim-surround")
if surround_status then
    surround.setup({})
end

-- Autocompletion
local cmp_status, cmp = pcall(require, "cmp")
local luasnip_status, luasnip = pcall(require, "luasnip")

if cmp_status and luasnip_status then
    cmp.setup({
        snippet = {
            expand = function(args)
                luasnip.lsp_expand(args.body)
            end,
        },
        mapping = cmp.mapping.preset.insert({
            ['<C-b>'] = cmp.mapping.scroll_docs(-4),
            ['<C-f>'] = cmp.mapping.scroll_docs(4),
            ['<C-Space>'] = cmp.mapping.complete(),
            ['<C-e>'] = cmp.mapping.abort(),
            ['<CR>'] = cmp.mapping.confirm({ select = true }),
            ['<Tab>'] = cmp.mapping(function(fallback)
                if cmp.visible() then
                    cmp.select_next_item()
                elseif luasnip.expand_or_jumpable() then
                    luasnip.expand_or_jump()
                else
                    fallback()
                end
            end, { "i", "s" }),
            ['<S-Tab>'] = cmp.mapping(function(fallback)
                if cmp.visible() then
                    cmp.select_prev_item()
                elseif luasnip.jumpable(-1) then
                    luasnip.jump(-1)
                else
                    fallback()
                end
            end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
            { name = 'nvim_lsp' },
            { name = 'luasnip' },
            { name = 'buffer' },
            { name = 'path' }
        })
    })
end

-- Native LSP Configuration
local servers = { "pyright", "jdtls", "ccls", "lua_ls", "ts_ls" }
for _, lsp in ipairs(servers) do
    if vim.lsp.config then
        vim.lsp.config[lsp] = vim.tbl_deep_extend("force", {
            cmd = { lsp },
            root_dir = function(fname)
                local target_path = type(fname) == "string" and fname or vim.api.nvim_buf_get_name(0)
                if target_path == "" then
                    return vim.fn.getcwd()
                end
                local found = vim.fs.find({ ".git", "pom.xml", "Cargo.toml", "package.json", "Makefile" }, { upward = true, path = target_path })[1]
                return found and vim.fs.dirname(found) or vim.fn.getcwd()
            end,
        }, vim.lsp.config[lsp] or {})
        vim.lsp.enable(lsp)
    else
        local lspconfig = require("lspconfig")
        lspconfig[lsp].setup({
            root_dir = function(fname)
                local target_path = type(fname) == "string" and fname or vim.api.nvim_buf_get_name(0)
                if target_path == "" then
                    return vim.fn.getcwd()
                end
                local found = vim.fs.find({ ".git", "pom.xml", "Cargo.toml", "package.json", "Makefile" }, { upward = true, path = target_path })[1]
                return found and vim.fs.dirname(found) or vim.fn.getcwd()
            end,
        })
    end
end

-- Lualine
local lualine_status, lualine = pcall(require, "lualine")
if lualine_status then
    lualine.setup({
        options = { theme = 'tokyonight' }
    })
end

-- Gitsigns
local gitsigns_status, gitsigns = pcall(require, "gitsigns")
if gitsigns_status then
    gitsigns.setup()
end

-- Native Bottom Terminal Toggle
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

vim.keymap.set("n", "<M-\\>", toggle_terminal, { desc = "Toggle terminal split", noremap = true, silent = true })
vim.keymap.set("t", "<M-\\>", "<C-\\><C-n><C-w>c", { desc = "Close terminal split", noremap = true, silent = true })

-- Intelligent Multi-language Compile and Run Runner
vim.keymap.set("n", "<M-r>", function()
    vim.cmd("w")
    local ft = vim.bo.filetype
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

    vim.cmd("botright split | terminal cd " .. filepath .. " && " .. cmd)
end, { desc = "Compile and Run Multi-language", noremap = true, silent = true })

-- Indent Blankline Configuration
local ibl_status, ibl = pcall(require, "ibl")
if ibl_status then
    ibl.setup({
        indent = { 
            char = "│", 
            tab_char = "│",
        },
        scope = { enabled = true }, 
    })
end
