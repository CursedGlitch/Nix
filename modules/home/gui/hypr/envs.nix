{ config, pkgs, ... }:
# ========================================================================================================
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄      █▀▀ █▀▄█ █ █ ▀█▀ █▀█ █▀█ █▀▄█ █▀█▀█ █▀▀ █▀▄█ ▀█▀     
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓      ▓▀  █  ▓ █ ▓  ▓░ ▓▀▄ █ ▓ █  ▓ █   ▓ ▓▀  █  ▓  ▓░     
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀       ▀▀▀ ▀  ▀ ▀▀  ▀▀▀ ▀ ▀ ▀▀▀ ▀  ▀ ▀   ▀ ▀▀▀ ▀  ▀  ▀      
# ========================================================================================================
{
  wayland.windowManager.hyprland.settings = {
    env = [

      # Cursors & Icons
      "XCURSOR_SIZE, 28"
      "HYPRCURSOR_SIZE, 28"
      "XCURSOR_THEME, catppuccin-mocha-dark-cursors"
      "GTK_ICON_THEME, Tela-circle-black"

      # Wayland / Electron Scaling & Performance
      "NVD_BACKEND, direct"
      "MOZ_ENABLE_WAYLAND, 1"
      "ELECTRON_OZONE_PLATFORM_HINT, wayland"

      # Qt
      "QT_QPA_PLATFORM, wayland;xcb"
      "QT_WAYLAND_DISABLE_WINDOWDECORATION, 1"
    ];
  };
}
