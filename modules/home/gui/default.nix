{ config, pkgs, ... }:
# ───────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █ █ ▀█▀
# ▓░█ █ ▓  ▓░
# ▀▀▀ ▀▀▀ ▀▀▀
# ───────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Programs ──
  home.packages = with pkgs; [
    awww
    dunst
    grim
    hyprlock
    nwg-dock-hyprland
    qpwgraph
    rofi
    slurp
    upscayl
    waybar
  ];

  # ── Modules ──
  imports = [

    # Archive
    ./dunst.nix
    # Folders
    ./easyeffects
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
