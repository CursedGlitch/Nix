{ config, pkgs, ... }:
# ========================================================================================================
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ ▀█▀ █▀▀ █ █
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▓▀   ▓░ ▀▀▓ █▀▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀   ▀▀▀ ▀▀▀ ▀ ▀
# ========================================================================================================
{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set fish_greeting
      
      # Hermes environment variables
      set -gx HERMES_HOME "$HOME/.Project"
      set -gx OPENROUTER_API_KEY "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"

      # List aliases 
      alias ls="eza --icons --group-directories-first"
      alias ll="eza --icons --group-directories-first -1"
      alias la="eza --icons --group-directories-first -a"
      alias lt="eza --icons --group-directories-first --tree --level=2"

      # Git 
      alias gs="git status"
      alias ga="git add"
      alias gaa="git add ."
      alias gc="git commit -m"
      alias gp="git push"
      alias gpl="git pull"
      alias gl="git log --oneline --graph --decorate --all"
      alias diff="delta"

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

      # System 
      alias update="sudo nixos-rebuild switch --flake"
      alias clean="sudo nix-collect-garbage -d"
      alias gc-optimize="nix-store --optimize"
      alias clr="clear"
    '';
  };

  # Zoxide 
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true; 
  };

  # FZF 
  programs.fzf = {
    enable = true;
    enableFishIntegration = true; 
  };
}
