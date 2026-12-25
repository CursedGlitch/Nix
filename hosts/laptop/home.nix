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
  services.hyprpolkitagent.enable = true;

  # ── Idle ──
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "pidof hyprlock || hyprlock";
        after_sleep_cmd = "hyprctl dispatch 'hl.dsp.dpms(\"on\")'";
        ignore_dbus_inhibit = false;
      };

      listener = [
        {
          timeout = 300;
          "on-timeout" = "hyprctl dispatch 'hl.dsp.dpms(\"off\")'";
          "on-resume" = "hyprctl dispatch 'hl.dsp.dpms(\"on\")'";
        }
        {
          timeout = 600;
          "on-timeout" = "pidof hyprlock || hyprlock";
        }
        {
          timeout = 1200;
          "on-timeout" = ''
            [ "$(cat /sys/class/power_supply/A*/online 2>/dev/null | head -n1)" = "0" ] && systemctl suspend-then-hibernate
          '';
        }
      ];
    };
  };

  # ── Battery notifications ──
  systemd.user.services.battery-notify = {
    Unit.Description = "Notifica cuando la batería baja de los umbrales";
    Service = {
      Type = "oneshot";
      ExecStart = "${../../modules/home/scripts/battery-notify.sh}";
    };
  };
  systemd.user.timers.battery-notify = {
    Unit.Description = "Comprueba el nivel de batería cada 30 segundos";
    Timer = {
      OnBootSec = "30s";
      OnUnitActiveSec = "30s";
      AccuracySec = "5s";
    };
    Install.WantedBy = [ "timers.target" ];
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
