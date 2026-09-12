{ config, pkgs, ... }:

{
  # ==========================
  # CONFIG
  # ==========================
  wayland.windowManager.hyprland.settings = {
    windowrule = [
      # Terminal & Utilities
      "opacity 0.90 override 0.90 override, match:class kitty"
      "opacity 0.90 override 0.90 override, match:class org.kde.dolphin"
      "opacity 0.90 override 0.90 override, match:class thunar"
      "opacity 0.90 override 0.90 override, match:class yazi"

      # Browsers & Office
      "workspace 1 silent, match:class zen"
      "opacity 0.90 override 0.90 override, match:class code"
      "workspace 2 silent, match:class code"
      "opacity 0.90 override 0.90 override, match:class obsidian"
      "opacity 0.90 override 0.90 override, match:class org.pwmt.zathura"
      "fullscreen on, match:class qview"
      "fullscreen on, match:class obsidian"

      # Media & Communication
      "opacity 0.90 override 0.90 override, match:class spotify"
      "workspace 3 silent, match:class spotify"
      "opacity 0.90 override 0.90 override, match:class discord"
      "workspace 6 silent, match:class discord"
      "opacity 0.90 override 0.90 override, match:class org.telegram.desktop"
      "workspace 5 silent, match:class org.telegram.desktop"
      "opacity 0.90 override 0.90 override, match:class signal"
      "workspace 5 silent, match:class signal"

      # Gaming & Downloads
      "opacity 0.90 override 0.90 override, match:class steam"
      "workspace 4 silent, match:class steam"
      "workspace 4 silent, match:class osu!"
      "opacity 0.90 override 0.90 override, match:class qbittorrent"

      # System Pop-ups
      "float on, match:class blueman-manager"
      "center on, match:class blueman-manager"
      "size 600px 400px, match:class blueman-manager"
      "opacity 0.90 override 0.90 override, match:class blueman-manager"
    ];

    layerrule = [
      "blur on, match:namespace rofi"
      "ignore_alpha 0, match:namespace rofi"
    ];
  };
}	
