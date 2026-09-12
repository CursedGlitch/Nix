{ config, pkgs, ... }:

{
  # ==========================
  # CONFIG
  # ==========================
  wayland.windowManager.hyprland.settings = {
    env = [
      # Cursors & Icons
      "XCURSOR_SIZE, 24"
      "HYPRCURSOR_SIZE, 24"
      "XCURSOR_THEME, catppuccin-mocha-dark-cursors"
      "GTK_ICON_THEME, Tela-circle-black"

      # Wayland / Electron Scaling & Performance
      "NVD_BACKEND, direct"
      "MOZ_ENABLE_WAYLAND, 1"
      "ELECTRON_OZONE_PLATFORM_HINT, wayland"
    ];
  };
}
