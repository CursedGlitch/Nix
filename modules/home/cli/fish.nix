{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▀ ▀█▀ █▀▀ █ █
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓▀   ▓░ ▀▀▓ █▀▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀   ▀▀▀ ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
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
      rg = "command rg --smart-case";
      find = "command fd";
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
      update = "sudo nixos-rebuild switch --flake";
      check = "nix flake check";
      boot = "sudo nixos-rebuild boot --flake";
      try = "sudo nixos-rebuild test --flake";
      build = "sudo nixos-rebuild build --flake -Q";
      f-update = "nix flake update";
      clean = "sudo nix-collect-garbage -d";
      gc-optimize = "nix-store --optimize";
      clr = "clear";
      # Docker
      dc = "docker compose";
      dps = "docker ps --format 'table {{.Names}}\\t{{.Status}}\\t{{.Ports}}'";
      dlog = "docker logs -f";
      dex = "docker exec -it";
    };

    # ── SSH Aliases ──
    shellAbbrs = {
      ssh-laptop = "ssh crowy@192.168.0.117";
      ssh-pc = "ssh crow@192.168.0.116";
    };

    interactiveShellInit = ''
      set -g fish_greeting

      function nix --wraps nix --description 'nix sin ./result por defecto'
          if test (count $argv) -gt 0 and test "$argv[1]" = build
              for arg in $argv
                  switch $arg
                      case --no-link -o --out-link
                          command nix $argv
                          return
                  end
              end
              command nix build --no-link $argv[2..-1]
              return
          end
          command nix $argv
      end

      function fastfetch --wraps fastfetch --description 'fastfetch adaptable al tamaño de la terminal'
          set -l cols (tput cols 2>/dev/null)
          set -l lines (tput lines 2>/dev/null)
          test -n "$cols"; or set cols 100
          test -n "$lines"; or set lines 24

          if test "$cols" -ge 100; and test "$lines" -ge 27
              command fastfetch $argv
          else if test "$cols" -ge 89; and test "$lines" -ge 22
              command fastfetch --config ~/.config/fastfetch/config-medium.json $argv
          else if test "$cols" -ge 52; and test "$lines" -ge 27
              command fastfetch --logo none $argv
          else
              command fastfetch --config ~/.config/fastfetch/config-narrow.json $argv
          end
      end

      # ── Theme ──
      # Sintax
      set -g fish_color_normal                        '#c0caf5'
      set -g fish_color_command                       '#7aa2f7'
      set -g fish_color_keyword                       '#bb9af7'
      set -g fish_color_quote                         '#9ece6a'
      set -g fish_color_redirection                   '#7dcfff'
      set -g fish_color_end                           '#bb9af7'
      set -g fish_color_error                         '#f7768e'
      set -g fish_color_param                         '#c0caf5'
      set -g fish_color_comment                       '#565f89'
      set -g fish_color_operator                      '#7dcfff'
      set -g fish_color_escape                        '#bb9af7'
      set -g fish_color_autosuggestion                '#565f89'
      set -g fish_color_selection                     --background='#283457'
      set -g fish_color_search_match                  --background='#3b4261'
      # Prompt
      set -g fish_color_cwd                           '#7aa2f7'
      set -g fish_color_cwd_root                      '#f7768e'
      set -g fish_color_user                          '#9ece6a'
      set -g fish_color_host                          '#7aa2f7'
      set -g fish_color_host_remote                   '#9ece6a'
      set -g fish_color_status                        '#f7768e'
      set -g fish_color_cancel                        '#f7768e'
      # Pager (lista de completados)
      set -g fish_pager_color_progress                '#565f89'
      set -g fish_pager_color_background              --background='#1a1b26'
      set -g fish_pager_color_prefix                  '#7aa2f7' --bold
      set -g fish_pager_color_completion              '#c0caf5'
      set -g fish_pager_color_description             '#565f89'
      set -g fish_pager_color_selected_background     --background='#1a1b26'
      set -g fish_pager_color_selected_prefix         '#7aa2f7' --bold --underline
      set -g fish_pager_color_selected_completion     '#7aa2f7' --bold --underline
      set -g fish_pager_color_selected_description    '#c0caf5' --underline
      set -g fish_pager_color_secondary_background    --background='#1a1b26'
      set -g fish_pager_color_secondary_prefix        '#7aa2f7'
      set -g fish_pager_color_secondary_completion    '#c0caf5'
      set -g fish_pager_color_secondary_description   '#565f89'
    '';
  };

  # ── Carapace ──
  programs.carapace = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
  };
}
