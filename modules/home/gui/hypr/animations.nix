{ config, pkgs, ... }:
# ========================================================================================================
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄      █▀█ █▀▄█ ▀█▀ █▀█▀█ █▀█ ▀█▀ ▀█▀ █▀█ █▀▄█ █▀▀
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓      █▀▓ █  ▓  ▓░ █   ▓ █▀▓  ▓░  ▓░ █ ▓ █  ▓ ▀▀▓
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀       ▀ ▀ ▀  ▀ ▀▀▀ ▀   ▀ ▀ ▀  ▀  ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀
# ========================================================================================================
{
  wayland.windowManager.hyprland.settings = {
    animations = {
      enabled = true;

      bezier = [
        "easeOutQuint, 0.23, 1, 0.32, 1"
        "easeInOutCubic, 0.65, 0.05, 0.36, 1"
        "linear, 0, 0, 1, 1"
        "almostLinear, 0.5, 0.5, 0.75, 1"
        "quick, 0.15, 0, 0.1, 1"
        "fluent, 0.1, 0.9, 0.2, 1.0"
      ];

      # Timing & Visual Effects 
      animation = [
        "global, 1, 7, default"
        "border, 1, 4, easeOutQuint"
        "windows, 1, 4, fluent"
        "windowsIn, 1, 3.5, easeOutQuint, popin 80%"
        "windowsOut, 1, 3, linear, popin 80%"
        "fadeIn, 1, 3, almostLinear"
        "fadeOut, 1, 3, almostLinear"
        "fade, 1, 3, quick"
        "layers, 1, 3, easeOutQuint"
        "layersIn, 1, 3, easeOutQuint, fade"
        "layersOut, 1, 3, linear, fade"
        "fadeLayersIn, 1, 3, almostLinear"
        "fadeLayersOut, 1, 3, almostLinear"
  
        # Faster & Cleaner Workspace 
        "workspaces, 1, 4, fluent, slidevert"
        "workspacesIn, 1, 4, fluent, slidevert"
        "workspacesOut, 1, 4, fluent, slidevert"
      ];
    };
  };
}
