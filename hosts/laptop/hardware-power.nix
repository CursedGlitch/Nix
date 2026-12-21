{ ... }:
# ─────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀█ █▀█ █   █ █▀▀ █▀█
# █  ▓  ▓░ ▄▀▄    ▓▀  █ ▓ █ █ ▓ ▓▀  ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀    ▀   ▀▀▀ ▀▀▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────
{
  # ── Power Management ──
  services.power-profiles-daemon.enable = true;
  services.tlp.enable = false;
  # ── Thermal ──
  services.thermald.enable = false;
  # ── Bat / Energy ──
  services.upower = {
    enable = true;
    criticalPowerAction = "PowerOff";
  };
  # ── Kernel Memory ──
  boot.kernel.sysctl."vm.swappiness" = 10; # RAM over swap space
  # ── Hibernate ──
  boot.kernelParams = [ "mem_sleep_default=s2idle" ];
  # TODO: al reinstalar, descomentar y poner el UUID de la swap nueva
  # (el que genere nixos-generate-config en hardware-configuration.nix).
  # boot.resumeDevice = "/dev/disk/by-uuid/REEMPLAZAR";
  systemd.sleep.settings.Sleep.HibernateDelaySec = "1h";
}
