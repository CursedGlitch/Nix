{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▀ ▀█▀ █▀▀ █ █
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓▀   ▓░ ▀▀▓ █▀▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀   ▀▀▀ ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.fish = {
    enable = true;

    shellAliases = {
      ls = "eza --icons --group-directories-first";
      ll = "eza --icons --group-directories-first -1";
      la = "eza --icons --group-directories-first -a";
      lt = "eza --icons --group-directories-first --tree --level=2";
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
      update = "sudo nixos-rebuild switch --flake";
      check = "nix flake check";
      boot = "sudo nixos-rebuild boot --flake";
      try = "sudo nixos-rebuild test --flake";
      f-update = "nix flake update";
      clean = "sudo nix-collect-garbage -d";
      gc-optimize = "nix-store --optimize";
      clr = "clear";
      dc = "docker compose";
      dps = "docker ps --format 'table {{.Names}}\\t{{.Status}}\\t{{.Ports}}'";
      dlog = "docker logs -f";
      dex = "docker exec -it";
    };

    shellAbbrs = {
      ssh-laptop = "ssh crowy@192.168.0.117";
      ssh-pc = "ssh crow@192.168.0.116";
    };

    interactiveShellInit = ''
      set -g fish_greeting

      function nix --wraps nix --description 'nix sin ./result por defecto'
          if test (count $argv) -gt 0; and test "$argv[1]" = build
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
    '';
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
