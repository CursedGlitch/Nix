{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▀ ▀█▀ █▀▀ █ █
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓▀   ▓░ ▀▀▓ █▀▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀   ▀▀▀ ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../palette.nix;
in

{
  programs.fish = {
    enable = true;

    # ── List ──
    shellAliases = {
      # Terminal
      ls = "eza --icons --group-directories-first";
      ll = "eza --icons --group-directories-first -1";
      la = "eza --icons --group-directories-first -a";
      lt = "eza --icons --group-directories-first --tree --level=2";
      # CLI tool
      cat = "bat --paging=never";
      ps = "procs";
      top = "btop";
      htop = "btop";
      df = "duf";
      du = "dust";
      curl = "curlie";
      diff = "delta";
      unimatrix = "unimatrix -c blue";
      clock = "clock-rs -t -B";
      stopwatch = "clock-rs stopwatch";
      lava = "lavat -G";
      # System
      update = "sudo nixos-rebuild switch --flake $HOME/Nix";
      check = "nix flake check $HOME/Nix";
      boot = "sudo nixos-rebuild boot --flake $HOME/Nix";
      try = "sudo nixos-rebuild test --flake $HOME/Nix";
      build = "sudo nixos-rebuild build --flake $HOME/Nix -Q";
      f-update = "nix flake update $HOME/Nix";
      clean = "sudo nix-collect-garbage -d";
      gc-optimize = "sudo nix-store --optimize";
      clr = "clear";
      # Docker
      dc = "docker compose";
      dps = "docker ps --format 'table {{.Names}}\\t{{.Status}}\\t{{.Ports}}'";
      dlog = "docker logs -f";
      dex = "docker exec -it";
    };

    # ── Abbreviations ──
    shellAbbrs = {
      nixb = "nix build --no-link";
    };

    interactiveShellInit = ''
      set -g fish_greeting

      # ── Theme ──
      # Sintax
      set -g fish_color_normal                        '${palette.fg}'
      set -g fish_color_command                       '${palette.blue}'
      set -g fish_color_keyword                       '${palette.magenta}'
      set -g fish_color_quote                         '${palette.green}'
      set -g fish_color_redirection                   '${palette.cyan}'
      set -g fish_color_end                           '${palette.magenta}'
      set -g fish_color_error                         '${palette.red}'
      set -g fish_color_param                         '${palette.fg}'
      set -g fish_color_comment                       '${palette.bare palette.comment}'
      set -g fish_color_operator                      '${palette.cyan}'
      set -g fish_color_escape                        '${palette.magenta}'
      set -g fish_color_autosuggestion                '${palette.comment}'
      set -g fish_color_selection                     --background='${palette.selection}'
      set -g fish_color_search_match                  --background='${palette.search}'
      # Pager 
      set -g fish_pager_color_progress                '${palette.comment}'
      set -g fish_pager_color_background              --background='${palette.bg}'
      set -g fish_pager_color_prefix                  '${palette.blue}' --bold
      set -g fish_pager_color_completion              '${palette.fg}'
      set -g fish_pager_color_description             '${palette.comment}'
      set -g fish_pager_color_selected_background     --background='${palette.bg}'
      set -g fish_pager_color_selected_prefix         '${palette.blue}' --bold --underline
      set -g fish_pager_color_selected_completion     '${palette.blue}' --bold --underline
      set -g fish_pager_color_selected_description    '${palette.fg}' --underline
      set -g fish_pager_color_secondary_background    --background='${palette.bg}'
      set -g fish_pager_color_secondary_prefix        '${palette.blue}'
      set -g fish_pager_color_secondary_completion    '${palette.fg}'
      set -g fish_pager_color_secondary_description   '${palette.comment}'
    '';
  };

  # ── Carapace ──
  programs.carapace = {
    enable = true;
    enableFishIntegration = true;
  };
  # ── Zoxide ──
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };
  # ── FZF ──
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
    # Ctrl-R lo gestiona Atuin
    historyWidget.fish.command = "";
  };
}
