{ config, pkgs, ... }:
# ========================================================================================================
# █▀▀ █ █ ▀█▀
# ▓░█ █ ▓  ▓░
# ▀▀▀ ▀▀▀ ▀▀▀
# ========================================================================================================
{
  home.packages = with pkgs; [
    awww
    dunst
    grim
    hyprlock
    rofi
    slurp
    waybar
    wlogout
    qt6.qtwayland
    qt5.qtwayland
  ];

  # ==========================
  # IMPORTS 
  # ==========================
  imports = [

    # Archive
    ./dunst.nix

    # Folders
    ./gtk
    ./hypr
    ./kitty
    ./rofi
    ./thunar
    ./waybar
    ./wlogout
    ./zathura
  ];
}
