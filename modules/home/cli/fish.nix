{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▀ ▀█▀ █▀▀ █ █
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓▀   ▓░ ▀▀▓ █▀▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀   ▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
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
    '';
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
  };
}
