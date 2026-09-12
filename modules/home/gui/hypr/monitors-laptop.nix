{ config, pkgs, ... }:

{
  # ==========================
  # CONFIG
  # ==========================
  wayland.windowManager.hyprland.settings = {
    monitor = [
      "eDP-1, preferred, auto, 1"
    ];

    workspace = [
      "1, monitor:eDP-1, default:true"
      "2, monitor:eDP-1"
      "3, monitor:eDP-1"
      "4, monitor:eDP-1"
      "5, monitor:eDP-1"
    ];
  };
}
