{ config, pkgs, inputs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █ █ █▀█ █▀█▀█ █▀▀
# █  ▓  ▓░ ▄▀▄    █▀▓ █ ▓ █   ▓ ▓▀
# ▀  ▀ ▀▀▀ ▀ ▀    ▀ ▀ ▀▀▀ ▀   ▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── User ──
  home.username = "crow";
  home.homeDirectory = "/home/crow";
  home.stateVersion = "26.05";

  # ── Hyprland ──
  wayland.windowManager.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
  };
  services.hyprpolkitagent.enable = true;
 
  # ── Idle ──
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = "hyprctl dispatch dpms on";
      };
      listener = [
        { 
          timeout = 300; 
          on-timeout = "loginctl lock-session"; }
        {
          timeout = 600;
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";
        }
      ];
    };
  };

  # ── Session Variables ──
  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";    # Enable Wayland support for Firefox
    MOZ_DBUS_REMOTE = "1";       # Enable D-Bus remote for Firefox
  };

  # ── Modules ──
  imports = [
    inputs.sops-nix.homeManagerModules.sops
    ../../modules/home/cli
    ../../modules/home/dev
    ../../modules/home/gaming
    ../../modules/home/gui
    ../../modules/home/stream
    ../../modules/home/common.nix
  ];
}
