{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █ █ ▀█▀
# ▓░█ █ ▓  ▓░
# ▀▀▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Programs ──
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

  # ── Imports ──
  imports = [

    # Archive
    ./dunst.nix
    # Folders
    ./ghostty
    ./gtk
    ./hypr
    ./kitty
    ./rofi
    ./thunar
    ./waybar
    ./wlogout
    ./zathura
  ];
