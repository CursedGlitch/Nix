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
    nwg-dock-hyprland
  ];

  # ── Modules ──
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
