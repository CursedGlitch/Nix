{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ ▀█▀ █▀█ █▀█ ▀█▀ █▀▀ █ █ ▀█▀ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▀▀▓  ▓░ █▀▓ ▓▀▄  ▓░ ▀▀▓ █▀▓  ▓░ ▓▀ 
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀▀  ▀  ▀ ▀ ▀ ▀  ▀  ▀▀▀ ▀ ▀ ▀▀▀ ▀  
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.starship = {
    enable = true;
    enableFishIntegration = true; 
    settings = {
      add_newline = true;
      command_timeout = 200;

      # ── Define the main multi-line prompt layout structure using modules ──
      format = ''
        [$username]($style) $directory $git_branch$git_status $nodejs $python $rust $golang $c $cpp $java $php $lua $zig $bun $docker_context $nix_shell
        [$character](bold green) 
      '';
      # ── User Module Styling & Configuration ──
      username = {
        style_user = "bold blue";
        format = "[$user]($style)";
        show_always = true;
      };

      # ── Current Working Directory Module ──
      directory = {
        style = "cyan";
        format = "[\\[$path\\]]($style)";
        truncation_length = 2;
        truncation_symbol = "󰉋 /";
        home_symbol = "󰉋 ~";
        read_only = " [󰌾]";
        substitutions = {
          "Documents" = "󰈙 docs";
          "Downloads" = "󰉍 down";
          "Music" = "󰝚 music";
          "Pictures" = "󰋩 pics";
          "Videos" = "󰕧 vids";
          "Desktop" = "󰇄 desk";
          "Code" = "󰲋 code";
          "Games" = "󰊗 games";
          "Projects" = "󰏓 proj";
          ".config" = " config";
        };
      };

      # ── Git Branch Module ──
      git_branch = {
        symbol = " ";
        style = "purple";
        format = "[\\[$symbol$branch\\]]($style) ";
      };
      # ── Git Repository Status ──
      git_status = {
        format = "([$all_status$ahead_behind]($style))";
        style = "bright-black";
        conflicted = "[󰞇 $count](red) ";
        ahead = "[⇡$count](cyan) ";
        behind = "[⇣$count](cyan) ";
        diverged = "[⇕⇡$count⇣$count](yellow) ";
        untracked = "[󰞋 $count](cyan) ";
        stashed = "[󰏖 $count](purple) ";
        modified = "[󱗜 $count](yellow) ";
        staged = "[+$count](green) ";
        renamed = "[󰁕 $count](purple) ";
        deleted = "[󰆴 $count](red) ";
      };

      # ── Prompt Character Indicator ──
      character = {
        success_symbol = "❯";
        error_symbol = "❯";
      };

      # Nix Shell 
      nix_shell = {
        format = "[$symbol$state]($style) ";
        symbol = "󱄅 ";
        style = "bold blue";
      };

      # Docker 
      docker_context = {
        format = "[$symbol$context]($style) ";
        symbol = "󰡨 ";
        style = "blue";
        only_with_files = true; 
      };
    };
  };
}
