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
    ./hypr
    ./dunst.nix
    ./rofi/rofi.nix
    ./kitty.nix
    ./gtk/gtk.nix
    ./wlogout/logout.nix
    ./zathura.nix
    ./thunar.nix
  ];
}
