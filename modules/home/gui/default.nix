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

    # Programs
    anydesk
    rustdesk-flutter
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
