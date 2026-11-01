{ config, pkgs, ... }:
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
      noice-nvim
      dressing-nvim
      indent-blankline-nvim
      nvim-colorizer-lua
      markdown-preview-nvim
      lualine-nvim
      gitsigns-nvim
      # ── Navigation & Exploration ── 
      telescope-nvim
      oil-nvim
      neo-tree-nvim
      flash-nvim
      project-nvim
      aerial-nvim
      # ── LSP, Completion & Syntax ── 
      nvim-lspconfig
      nvim-cmp
      cmp-nvim-lsp
      luasnip
      lspkind-nvim
      nvim-treesitter.withAllGrammars
      trouble-nvim
      # ── Editing ──
      treesj
      tabout-nvim
      modicator-nvim
      tiny-cmdline-nvim
      nvim-hlslens
      conform-nvim
      toggleterm-nvim
      nvim-autopairs
      nvim-surround
      which-key-nvim
      vim-visual-multi
      grug-far-nvim
      vim-easy-align
      neotest
    ];
  };

  xdg.configFile."nvim" = {
    source = ./.;
    recursive = true;
    force = true;
  };
}
