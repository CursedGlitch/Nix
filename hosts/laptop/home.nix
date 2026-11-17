{ config, pkgs, inputs, ... }:
# ──────────────────────────────────────────────────────────────────────────────────────────────────────── 
# █▀▄█ ▀█▀ ▓░█      █ █ █▀█ █▀█▀█ █▀▀
# █  ▓  ▓░ ▄▀▄      █▀▓ █ ▓ █   ▓ ▓▀ 
# ▀  ▀ ▀▀▀ ▀ ▀      ▀ ▀ ▀▀▀ ▀   ▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── User ──
  home.username = "crowy";
  home.homeDirectory = "/home/crowy";
  home.stateVersion = "26.05";

  # ── Hyprland ──
  wayland.windowManager.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
  };
  services.hyprpolkitagent.enable = true;

  # ── Session Variables ──
  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";   # Enable Wayland support for Firefox
    MOZ_DBUS_REMOTE = "1";      # Enable D-Bus remote for Firefox
  };

  # ── Modules ──
  imports = [
    ../../modules/home/cli
    ../../modules/home/dev
    ../../modules/home/gaming
    ../../modules/home/gui
    ../../modules/home/stream
    ../../modules/home/common.nix
    ../../modules/home/stream/davinci.nix
  ];
}
