{ lib, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▄█ █ █ ▀█▀ █▀█▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      █  ▓ █ ▓  ▓░ █   ▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀  ▀ ▀▀  ▀▀▀ ▀   ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
      # ── UI ──
      tokyonight-nvim
      alpha-nvim
      nvim-web-devicons 
      nui-nvim 
      nvim-notify 
      noice-nvim
      dressing-nvim
      indent-blankline-nvim
      nvim-colorizer-lua
      render-markdown-nvim 
      lualine-nvim
      gitsigns-nvim
      # ── Navigation & Exploration ──
      telescope-nvim
      plenary-nvim 
      oil-nvim
      neo-tree-nvim
      flash-nvim
      project-nvim
      aerial-nvim
      # ── LSP, Completion & Syntax ──
      nvim-lspconfig
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      cmp_luasnip
      luasnip
      friendly-snippets
      lspkind-nvim
      nvim-treesitter.withAllGrammars
      trouble-nvim
      # ── Editing ──
      treesj
      modicator-nvim
      nvim-hlslens
      conform-nvim
      toggleterm-nvim
      nvim-autopairs
      nvim-surround
      which-key-nvim
      vim-visual-multi
      grug-far-nvim
      vim-easy-align
    ];
  };

  xdg.configFile."nvim" = {
    source = lib.fileset.toSource {
      root = ./.;
      fileset = lib.fileset.fileFilter (file: file.hasExt "lua") ./.;
    };
    recursive = true;
    force = true;
  };
}
