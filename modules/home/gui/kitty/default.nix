{ config, pkgs, ... }:

{
  # ==========================
  # IMPORTS
  # ==========================
  imports = [
    ./settings.nix
    ./colors.nix
    ./keybindings.nix
  ];

  # ==========================
  # PROGRAM
  # ==========================
  programs.kitty = {
    enable = true;
    package = pkgs.kitty;

    font = {
      name = "Hack Nerd Font";
      size = 14.0;
    };
  };
}
