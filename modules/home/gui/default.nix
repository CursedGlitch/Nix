{ config, pkgs, ... }:

{
  # ==========================
  # PACKAGES
  # ==========================
  home.packages = with pkgs; [
    waybar
    dunst
    rofi
    awww
    wlogout
    grim
    slurp
  ];

  # ==========================
  # IMPORTS 
  # ==========================
  imports = [
    ./dunst.nix
    ./kitty.nix
    ./thunar.nix
    ./zathura.nix
    ./gtk/gtk.nix
    ./hypr
    ./rofi/rofi.nix
    ./wlogout/logout.nix
    ./zathura.nix
  ];
}
