{ config, pkgs, ... }:

{
  imports = [
    ./colors.nix
    ./settings.nix
    ./keybindings.nix
  ];

  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty;

    settings = {
      font-family = "JetBrainsMono Nerd Font";
      font-size = 14;
    };
  };
}
