{ config, pkgs, ... }:

{
  # ==========================
  # PACKAGES
  # ==========================
  home.packages = with pkgs; [
    awww
    dunst
    grim
    hyprlock
    rofi
    slurp
    waybar
    wlogout
  ];

  # ==========================
  # IMPORTS 
  # ==========================
  imports = [
    ./gtk
    ./hypr
    ./kitty
    ./rofi
    ./thunar
    ./waybar
    ./wlogout
    ./zathura
    ./dunst.nix
  ];
}
