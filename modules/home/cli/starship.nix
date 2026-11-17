{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ ▀█▀ █▀█ █▀█ ▀█▀ █▀▀ █ █ ▀█▀ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▀▀▓  ▓░ █▀▓ ▓▀▄  ▓░ ▀▀▓ █▀▓  ▓░ ▓▀
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀▀  ▀  ▀ ▀ ▀ ▀  ▀  ▀▀▀ ▀ ▀ ▀▀▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
let
  shortVersion = "v\${major}.\${minor}";
in
{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      # ── Global ──
      add_newline = true;
      command_timeout = 500; 
      palette = "tokyonight";

      palettes.tokyonight = {
        bg = "#1a1b26";
        fg = "#c0caf5";
        black = "#15161e";
        red = "#f7768e";
        green = "#9ece6a";
        yellow = "#e0af68";
        blue = "#7aa2f7";
        magenta = "#bb9af7";
        cyan = "#7dcfff";
        white = "#a9b1d6";
        dim = "#414868";
      };
      format = "$username$hostname$directory$git_branch$git_status$cmd_duration$jobs$nodejs$python$rust$golang$c$cpp$java$php$lua$zig$bun$docker_context$nix_shell\n$character";

      # ── User / host ──
      username = {
        show_always = false; 
        style_user = "bold blue";
        style_root = "bold red";
        format = "[$user]($style) ";
      };
      hostname = {
        ssh_only = true;
        trim_at = ".";
        style = "bold red";
        format = "[$hostname]($style) ";
      };

      # ── Directory ──
      directory = {
        style = "cyan";
        format = "[\\[$path\\]]($style) ";
        truncation_length = 3;
        truncate_to_repo = false; 
        truncation_symbol = "…/";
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

      # ── Git ──
      git_branch = {
        symbol = " ";
        style = "magenta";
        truncation_length = 24;
        truncation_symbol = "…";
        format = "[\\[$symbol$branch\\]]($style) ";
      };
      git_status = {
        style = "dim";
        format = "([$all_status$ahead_behind]($style)) ";
        conflicted = "[󰞇 $count](red) ";
        ahead = "[⇡$count](cyan) ";
        behind = "[⇣$count](cyan) ";
        diverged = "[⇕⇡$count⇣$count](yellow) ";
        untracked = "[󰞋 $count](cyan) ";
        stashed = "[󰏖 $count](magenta) ";
        modified = "[󱗜 $count](yellow) ";
        staged = "[+$count](green) ";
        renamed = "[󰁕 $count](magenta) ";
        deleted = "[󰆴 $count](red) ";
      };

      # ── Command feedback ──
      cmd_duration = {
        min_time = 2000;
        show_milliseconds = false;
        style = "yellow";
        format = "[󱎫 $duration]($style) ";
      };
      jobs = {
        symbol = "󰒓 ";
        style = "bold cyan";
        format = "[$symbol$number]($style) ";
      };
      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
        vimcmd_symbol = "[❮](bold yellow)";
      };

      # ── Environment ──
      nix_shell = {
        symbol = "󱄅 ";
        style = "bold blue";
        format = "[$symbol$state]($style) ";
      };
      docker_context = {
        symbol = "󰡨 ";
        style = "bold blue";
        only_with_files = true;
        format = "[$symbol$context]($style) ";
      };

      # ── Languages (icon + short version) ──
      nodejs = {
        symbol = " ";
        style = "green";
        version_format = shortVersion;
        format = "[$symbol($version )]($style) ";
      };
      python = {
        symbol = " ";
        style = "yellow";
        version_format = shortVersion;
        format = "[$symbol($version )]($style) ";
      };
      rust = {
        symbol = " ";
        style = "red";
        version_format = shortVersion;
        format = "[$symbol($version )]($style) ";
      };
      golang = {
        symbol = " ";
        style = "cyan";
        version_format = shortVersion;
        format = "[$symbol($version )]($style) ";
      };
      c = {
        symbol = " ";
        style = "blue";
        version_format = shortVersion;
        format = "[$symbol($version(-$name) )]($style) ";
      };
      cpp = {
        symbol = " ";
        style = "blue";
        version_format = shortVersion;
        format = "[$symbol($version(-$name) )]($style) ";
      };
      java = {
        symbol = " ";
        style = "red";
        version_format = shortVersion;
        format = "[$symbol($version )]($style) ";
      };
      php = {
        symbol = " ";
        style = "magenta";
        version_format = shortVersion;
        format = "[$symbol($version )]($style) ";
      };
      lua = {
        symbol = " ";
        style = "blue";
        version_format = shortVersion;
        format = "[$symbol($version )]($style) ";
      };
      zig = {
        symbol = " ";
        style = "yellow";
        version_format = shortVersion;
        format = "[$symbol($version )]($style) ";
      };
      bun = {
        symbol = " ";
        style = "white";
        version_format = shortVersion;
        format = "[$symbol($version )]($style) ";
      };
    };
  };
}
