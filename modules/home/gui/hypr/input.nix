{ config, pkgs, ... }:
# ========================================================================================================
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄      ▀█▀ █▀▄█ █▀█ █ █ ▀█▀ █▀▀
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓       ▓░ █  ▓ ▓▀  █ ▓  ▓░ ▀▀▓
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀       ▀▀▀ ▀  ▀ ▀   ▀▀▀  ▀  ▀▀▀
# ========================================================================================================
{
  wayland.windowManager.hyprland.settings = {
    input = {
      kb_layout = "us";
      follow_mouse = 1; 
      sensitivity = 0;
      accel_profile = "flat";

      touchpad = {
        natural_scroll = true;
        tap-to-click = true;
        disable_while_typing = true;
      };
    };
  };
}
