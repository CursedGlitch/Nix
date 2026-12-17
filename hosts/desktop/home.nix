{ inputs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █ █ █▀█ █▀█▀█ █▀▀
# █  ▓  ▓░ ▄▀▄    █▀▓ █ ▓ █   ▓ ▓▀
# ▀  ▀ ▀▀▀ ▀ ▀    ▀ ▀ ▀▀▀ ▀   ▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── User ──
  home.username = "crow";
  home.homeDirectory = "/home/crow";
  home.stateVersion = "26.05";

  # ── Hyprland ──
  services.hyprpolkitagent.enable = true;
  # ── Idle ──
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = "hyprctl dispatch 'hl.dsp.dpms(\"on\")'";
      };
      listener = [
        {
          timeout = 1000;
          on-timeout = "loginctl lock-session";
        }
        {
          timeout = 2000;
          on-timeout = "hyprctl dispatch 'hl.dsp.dpms(\"off\")'";
          on-resume = "hyprctl dispatch 'hl.dsp.dpms(\"on\")'";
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
