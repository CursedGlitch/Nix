{ lib, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▄█ █ █ ▀█▀ █▀█▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    █  ▓ █ ▓  ▓░ █   ▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀  ▀ ▀▀  ▀▀▀ ▀   ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # ── List ──
    plugins = with pkgs.vimPlugins; [
      # ── UI ──
      tokyonight-nvim                   # Tokyo Night color scheme
      alpha-nvim                        # Start/Dashboard screen
      nvim-web-devicons                 # Nerd Font icons
      nui-nvim                          # UI component library
      nvim-notify                       # Notification manager
      noice-nvim                        # Experimental UI replacement
      dressing-nvim                     # Neovim's native vim.ui interfaces
      indent-blankline-nvim             # Indentation guides/lines
      nvim-colorizer-lua                # Color highlighter for hex codes, RGB, etc.
      render-markdown-nvim              # Plugin to render Markdown files
      lualine-nvim                      # Statusline
      gitsigns-nvim                     # Git sign column integration
      # ── Navigation & Exploration ──
      telescope-nvim                    # Fuzzy finder over lists
      plenary-nvim                      # Lua function library
      oil-nvim                          # Filesystem like a normal buffer
      neo-tree-nvim                     # File and directory explorer tree sidebar
      flash-nvim                        # Fast navigation plugin
      project-nvim                      # Superior project management plugin
      aerial-nvim                       # Code outline window/sidebar showing symbols, functions, etc.
      # ── LSP, Completion & Syntax ──
      nvim-lspconfig                    # Quickstart Language Server Protocol (LSP)
      nvim-cmp                          # Completion engine plugin
      cmp-nvim-lsp                      # Built-in LSP client
      cmp-buffer                        # Text completions from open buffers
      cmp-cmdline                       # Command-line completions
      cmp-path                          # Filesystem path completions
      cmp_luasnip                       # LuaSnip snippet completions
      luasnip                           # Snippet engine implementation
      friendly-snippets                 # Set pre-configured snippets
      lspkind-nvim                      # VS Code-like pictograms/icons for nvim-cmp completion items
      nvim-treesitter.withAllGrammars   # Tree-sitter
      trouble-nvim                      # Pretty diagnostics, references, telescope results, and quickfix list viewer
      # ── Editing ──
      treesj                            # Plugin to split/join blocks of code
      modicator-nvim                    # Automatically changes line number colors Vim mode
      nvim-hlslens                      # Better search highlight integration and navigation helper
      conform-nvim                      # Formatter plugin
      toggleterm-nvim                   # Easily manage multiple terminal windows
      nvim-autopairs                    # Automated parenthesis, bracket, and quote pairing
      nvim-surround                     # Add, change, and delete surrounding pairs
      which-key-nvim                    # Popup with possible keybindings of the command
      vim-visual-multi                  # Multi-cursor support
      grug-far-nvim                     # Find and replace plugin
      vim-easy-align                    # Alignment filter plugin
    ];
  };

  # ── Configuration Directory ──
  xdg.configFile."nvim" = {
    source = lib.fileset.toSource {
      root = ./.;
      fileset = lib.fileset.fileFilter (file: file.hasExt "lua") ./.;
    };
    recursive = true;
    force = true;
  };

  # ── Paleta compartida para lualine y notify ──
  xdg.configFile."nvim/palette.lua".text = ''
    return {
      bg = "${palette.bg}",
      blue = "${palette.blue}",
      green = "${palette.green}",
    }
  '';
}
