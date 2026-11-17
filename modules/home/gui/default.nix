{ config, pkgs, ... }:
# ───────────────────────────────────────────────────────────────────────────────────────────────────>
# █▀▀ █ █ ▀█▀
# ▓░█ █ ▓  ▓░
# ▀▀▀ ▀▀▀ ▀▀▀
# ───────────────────────────────────────────────────────────────────────────────────────────────────>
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
    nwg-dock-hyprland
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
    ./nwg-dock-hyprland
    ./rofi
    ./thunar
    ./waybar
    ./wlogout
    ./zathura
  ];
}
