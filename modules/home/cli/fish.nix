{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ ▀█▀ █▀▀ █ █
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▓▀   ▓░ ▀▀▓ █▀▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀   ▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set fish_greeting
      
      # ── List ──  
      # Terminal 
      alias ls="eza --icons --group-directories-first"
      alias ll="eza --icons --group-directories-first -1"
      alias la="eza --icons --group-directories-first -a"
      alias lt="eza --icons --group-directories-first --tree --level=2"
      # CLI tool
      alias rg="command rg --smart-case"                                            
      alias find="command fd"
      alias cat="bat --paging=never"
      alias ps="procs"
      alias top="btop"
      alias htop="btop"
      alias df="duf"
      alias du="dust"
      alias curl="curlie"
      alias diff="delta"
      alias unimatrix="unimatrix -c blue"
      alias clock="clock-rs -t -B"
      alias stopwatch="clock-rs stopwatch"
      alias lava="lavat -G"
      # System 
      alias update="sudo nixos-rebuild switch --flake"
      alias check="nix flake check"
      alias boot="sudo nixos-rebuild boot --flake"
      alias try="sudo nixos-rebuild test --flake"
      alias f-update="nix flake update"
      alias clean="sudo nix-collect-garbage -d"
      alias gc-optimize="nix-store --optimize"
      alias clr="clear"
      # ── SSH Aliases ──
      abbr --add ssh-laptop "ssh crowy@192.168.0.117"
      abbr --add ssh-pc "ssh crow@192.168.0.116"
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
