{ config, pkgs, ... }:
# ========================================================================================================
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄      █▀▀ █▀▀ █▀▄█ █▀▀ █▀█ █▀█ █  
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓      ▓░█ ▓▀  █  ▓ ▓▀  ▓▀▄ █▀▓ ▓░ 
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀       ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀
# ========================================================================================================
{
  wayland.windowManager.hyprland.settings = {
    general = {
      gaps_in = 5;
      gaps_out = "5, 5, 5, 5";
      border_size = 2;
      
      "col.active_border" = "rgba(7aa2f7ee) rgba(bb9af7ee) 45deg";
      "col.inactive_border" = "rgba(1a1b26aa)";

      resize_on_border = false;
      allow_tearing = false;
      
      layout = "scrolling";
    };

    scrolling = {
      column_width = 0.5;
      direction = "right";
      fullscreen_on_one_column = true;
      
      follow_focus = true; 
      focus_fit_method = 1; 
   
      follow_min_visible = 0.4;
      wrap_focus = true;
      explicit_column_widths = "0.333, 0.5, 0.667, 1.0"; 
    };

    decoration = {
      rounding = 12;
      rounding_power = 2;

      active_opacity = 1.0;
      inactive_opacity = 0.85;

      shadow = {
        enabled = true;
        range = 6;
        render_power = 3;
        color = "rgba(1a1b2666)";
      };

      blur = {
        enabled = true;
        size = 4;
        passes = 2;
        vibrancy = 0.1696;
      };
    };

    misc = {
      force_default_wallpaper = -1;
      disable_hyprland_logo = false;
    };
  };
}
