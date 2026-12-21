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
    qpwgraph
    quickshell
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
    ./hyprfm
    ./kitty
    ./quickshell-dock
    ./rofi
    ./thunar
    ./waybar
    ./wlogout
    ./zathura
  ];
}
