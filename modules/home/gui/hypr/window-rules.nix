{ config, pkgs, ... }:
# ========================================================================================================
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄      █   █ ▀█▀ █▀▄█ █▀▄ █▀█ █   █      █▀█ █ █ █   █▀▀ █▀▀
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓      █ █ ▓  ▓░ █  ▓ █ ▓ █ ▓ █ █ ▓      ▓▀▄ █ ▓ ▓░  ▓▀  ▀▀▓
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀       ▀▀▀▀▀ ▀▀▀ ▀  ▀ ▀▀  ▀▀▀ ▀▀▀▀▀      ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀
# ========================================================================================================
{
  wayland.windowManager.hyprland.settings = {
    windowrule = [

      # Terminal & Utilities
      "opacity 0.85 override 0.85 override, match:class kitty"
      "opacity 0.85 override 0.85 override, match:class org.kde.dolphin"
      "opacity 0.85 override 0.85 override, match:class thunar"
      "opacity 0.85 override 0.85 override, match:class yazi"

      # Browsers & Office
      "workspace 1 silent, match:class zen"
      "opacity 0.90 override 0.85 override, match:class code"
      "workspace 2 silent, match:class code"
      "opacity 0.85 override 0.85 override, match:class obsidian"
      "opacity 0.85 override 0.85 override, match:class org.pwmt.zathura"
      "fullscreen on, match:class qview"
      "fullscreen on, match:class obsidian"

      # Media & Communication
      "opacity 0.85 override 0.85 override, match:class Spotify"
      "workspace 3 silent, match:class Spotify"
      "opacity 0.85 override 0.85 override, match:class discord"
      "workspace 6 silent, match:class discord"
      "opacity 0.85 override 0.85 override, match:class org.telegram.desktop"
      "workspace 5 silent, match:class org.telegram.desktop"
      "opacity 0.85 override 0.85 override, match:class signal"
      "workspace 5 silent, match:class signal"

      # Gaming & Downloads
      "opacity 0.85 override 0.85 override, match:class steam"
      "workspace 4 silent, match:class steam"
      "workspace 4 silent, match:class osu!"
      "opacity 0.85 override 0.85 override, match:class qbittorrent"

      # System Pop-ups
      # btop 
      "float on, match:class float-btop"
      "center on, match:class float-btop"
      "size 1200 700, match:class float-btop"
      "opacity 0.85 override 0.90 override, match:class float-btop"
      # calcurse 
      "float on, match:class float-calcurse"
      "center on, match:class float-calcurse"
      "size 1200 700, match:class float-calcurse"
      "opacity 0.85 override 0.90 override, match:class float-calcurse"
      # impala
      "float on, match:class float-impala"
      "center on, match:class float-impala"
      "size 1200 700, match:class float-impala"
      "opacity 0.85 override 0.90 override, match:class float-impala"
      # bluetui 
      "float on, match:class float-bluetui"
      "center on, match:class float-bluetui"
      "size 1200 700, match:class float-bluetui"
      "opacity 0.85 override 0.90 override, match:class float-bluetui"
      # Clipboard History
      "float on, match:class cliphist-popup"
      "center on, match:class cliphist-popup"
      "size 1200 700, match:class cliphist-popup"
      "opacity 0.85 override 0.90 override, match:class cliphist-popup"
    ];

    layerrule = [
      "blur on, match:namespace rofi"
      "ignore_alpha 0, match:namespace rofi"
    ];
  };
}       
