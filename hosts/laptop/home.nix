{ config, pkgs, inputs, ... }:
# ─────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █ █ █▀█ █▀█▀█ █▀▀
# █  ▓  ▓░ ▄▀▄    █▀▓ █ ▓ █   ▓ ▓▀
# ▀  ▀ ▀▀▀ ▀ ▀    ▀ ▀ ▀▀▀ ▀   ▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────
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

  # ── Idle ──
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "pidof hyprlock || hyprlock";
        after_sleep_cmd = "hyprctl dispatch dpms on";
        ignore_dbus_inhibit = false;
      };

      listener = [
        {
          timeout = 300;
          "on-timeout" = "hyprctl dispatch dpms off";
          "on-resume" = "hyprctl dispatch dpms on";
        }
        {
          timeout = 600;
          "on-timeout" = "pidof hyprlock || hyprlock";
        }
        {
          timeout = 1200;
          "on-timeout" = ''
            [ "$(cat /sys/class/power_supply/ADP1/online)" = "0" ] && systemctl suspend-then-hibernate
          '';
        }
      ];
    };
  };

  # ── Session Variables ──
  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";   # Enable Wayland support for Firefox
    MOZ_DBUS_REMOTE = "1";      # Enable D-Bus remote for Firefox
  };

  # ── nix-index ──
  programs.nix-index.enable = true;

  # ── Modules ──
  imports = [
    inputs.sops-nix.homeManagerModules.sops
    inputs.nix-index-database.homeModules.default
    ../../modules/home/cli
    ../../modules/home/dev
    ../../modules/home/gaming
    ../../modules/home/gui
    ../../modules/home/stream
    ../../modules/home/common.nix
  ];
}
