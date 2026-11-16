-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█ █▀▀    █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓ ▀▀▓    ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀    ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local function setup(name, opts)
  local ok, mod = pcall(require, name)
  if not ok then
    return nil
  end
  if type(mod.setup) == "function" then
    local ok_setup, err = pcall(mod.setup, opts or {})
    if not ok_setup then
      vim.notify(("nvim: setup(%s) failed: %s"):format(name, err), vim.log.levels.ERROR)
    end
  end
  return mod
end

-- ── Colorscheme ──
local tokyonight = setup("tokyonight", {
  transparent = true,
  styles = {
    sidebars = "transparent",
    floats = "transparent",
  },
})
if tokyonight then
  pcall(vim.cmd.colorscheme, "tokyonight")
end

-- ── which-key ──
setup("which-key", {
  preset = "modern",
  delay = 200,
  win = { border = "rounded" },
})

-- ── Indent guides ──
setup("ibl", {
  indent = { char = "│", tab_char = "│" },
  scope = { enabled = true },
})

-- ── Editing helpers ──
setup("nvim-autopairs")
setup("nvim-surround")

-- ── Filetype icons ──
setup("nvim-web-devicons", { default = true })

-- ── Completion ──
local cmp_status, cmp = pcall(require, "cmp")
if cmp_status then
  local has_luasnip, luasnip = pcall(require, "luasnip")
  local has_lspkind, lspkind = pcall(require, "lspkind")

  if has_luasnip then
    pcall(function()
      require("luasnip.loaders.from_vscode").lazy_load()
    end)
  end

  cmp.setup({
    snippet = has_luasnip and {
      expand = function(args)
        luasnip.lsp_expand(args.body)
      end,
    } or nil,
    window = {
      completion = cmp.config.window.bordered(),
      documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert({
      ["<C-b>"] = cmp.mapping.scroll_docs(-4),
      ["<C-f>"] = cmp.mapping.scroll_docs(4),
      ["<C-Space>"] = cmp.mapping.complete(),
      ["<C-e>"] = cmp.mapping.abort(),
      ["<CR>"] = cmp.mapping.confirm({ select = true }),
      ["<Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        else
          fallback()
        end
      end, { "i", "s" }),
      ["<S-Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        else
          fallback()
        end
      end, { "i", "s" }),
    }),
    sources = cmp.config.sources({
      { name = "nvim_lsp" },
      { name = "luasnip" },
    }, {
      { name = "buffer" },
      { name = "path" },
    }),
    formatting = has_lspkind and {
      format = lspkind.cmp_format({
        mode = "symbol_text",
        maxwidth = 50,
        ellipsis_char = "...",
      }),
    } or nil,
  })
end

-- ── Notifications & UI ──
setup("notify", {
  stages = "fade_in_slide_out",
  timeout = 2500,
  background_colour = "#1a1b26",
  render = "compact",
})

setup("noice", {
  lsp = {
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
      ["cmp.entry.get_documentation"] = true,
    },
  },
  presets = {
    bottom_search = true,
    command_palette = true,
    long_message_to_split = true,
    lsp_doc_border = true,
  },
  routes = {
    { filter = { event = "msg_show", kind = "", find = "written" }, opts = { skip = true } },
  },
})

setup("dressing", {
  input = { enabled = true, default_prompt = "➤ " },
  select = { enabled = true },
})

setup("colorizer", {
  user_default_options = {
    names = true,
    RGB = true,
    RRGGBB = true,
    RRGGBBAA = true,
    css = true,
    css_fn = true,
  },
})

setup("hlslens")
setup("modicator", { show_warnings = false })

-- ── Markdown rendering in-buffer ──
setup("render-markdown")

-- ── Diagnostics / outline ──
setup("trouble", {
  focus = true,
  auto_close = true,
  auto_preview = true,
})

setup("aerial", {
  backends = { "lsp", "treesitter", "markdown", "man" },
  layout = { default_direction = "right", min_width = 30 },
  show_guides = true,
  filter_kind = false,
})

-- ── Treesj ──
setup("treesj", { use_default_keymaps = false })

-- ── Formatting ──
setup("conform", {
  formatters_by_ft = {
    lua = { "stylua" },
    nix = { "nixfmt" },
    go = { "gofmt" },
  },
  formatters = {
    stylua = {
      prepend_args = { "--indent-type", "Spaces", "--indent-width", "2" },
    },
  },
  default_format_opts = {
    lsp_format = "fallback",
  },
})

-- ── Terminal ──
setup("toggleterm", {
  size = 15,
  open_mapping = [[<M-\>]],
  direction = "horizontal",
  shade_terminals = false,
  start_in_insert = true,
  insert_mappings = false,
  persist_size = true,
  close_on_exit = true,
})

-- ── File tree ──
setup("neo-tree", {
  close_if_last_window = true,
  enable_git_status = true,
  window = { width = 32 },
  filesystem = {
    follow_current_file = { enabled = true },
    use_libuv_file_watcher = true,
    filtered_items = { hide_dotfiles = false, hide_gitignored = true },
  },
})

-- ── Project detection ──
vim.g.project_history_no_data_notified = 1

setup("project", {
  manual_mode = false,
  silent_chdir = true,
  detection_methods = { "pattern" },
  patterns = {
    ".git",
    "flake.nix",
    "package.json",
    "Cargo.toml",
    "go.mod",
    "pyproject.toml",
    "pom.xml",
    "build.gradle",
    "build.gradle.kts",
    "Makefile",
    "CMakeLists.txt",
    "stylua.toml",
  },
})
