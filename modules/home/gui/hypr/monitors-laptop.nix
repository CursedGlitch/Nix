{ config, pkgs, ... }:
{ config, pkgs, ... }:
# ========================================================================================================
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄      █▀█▀█ █▀█ █▀▄█ ▀█▀ ▀█▀ █▀█ █▀█      █   █▀█ █▀█ ▀█▀ █▀█ █▀█
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓      █   ▓ █ ▓ █  ▓  ▓░  ▓░ █ ▓ ▓▀▄      ▓░  █▀▓ ▓▀   ▓░ █ ▓ ▓▀ 
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀       ▀   ▀ ▀▀▀ ▀  ▀ ▀▀▀  ▀  ▀▀▀ ▀ ▀      ▀▀▀ ▀ ▀ ▀    ▀  ▀▀▀ ▀  
# ========================================================================================================
{
  wayland.windowManager.hyprland.settings = {
    monitor = [
      # Monitor Secundario
      "HDMI-A-2, 1920x1080@60, -1080x0, 1, transform, 1"

      # Monitor Principal
      "DP-1, 2560x1440@144, 0x0, 1, bitdepth, 10"
    ];

    workspace = [
      "1, monitor:DP-1, default:true"
      "2, monitor:DP-1"
      "3, monitor:DP-1"
      "4, monitor:DP-1"
      "5, monitor:DP-1"
      "6, monitor:HDMI-A-2"
    ];

    render = {
      cm_auto_hdr = true; 
    };
  };
}
{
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
