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
  boot.kernel.sysctl."vm.swappiness" = 10;   # RAM over swap space
  # ── Hibernate ──
  boot.kernelParams = [ "mem_sleep_default=s2idle" ];
  # ── Swap ── 
  boot.resumeDevice = "/dev/disk/by-uuid/0bfff265-75d1-4933-9291-2fbc8480b686";
  systemd.sleep.settings.Sleep.HibernateDelaySec = "1h";
}
