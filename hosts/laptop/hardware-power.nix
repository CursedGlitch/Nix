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
  services.thermald.enable = true;
  # ── Bat / Energy ──
  services.upower = {
    enable = true;
    criticalPowerAction = "PowerOff";
  };
  # ── Kernel Memory ──
  boot.kernel.sysctl."vm.swappiness" = 10;        # RAM over swap space
  # ── Hibernate ──
  boot.kernelParams = [ "mem_sleep_default=s2idle" ];
  boot.resumeDevice = "/dev/disk/by-uuid/aa6c2d8d-2022-40be-9538-034e9453974d"; 
  systemd.sleep.settings.Sleep.HibernateDelaySec = "1h"; 
}
