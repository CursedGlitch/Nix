{ ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀    █▀█ █▀█ █   █ █▀▀ █▀█
# █  ▓  ▓░ ▄▀▄    █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀     ▓▀  █ ▓ █ █ ▓ ▓▀  ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀    ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀    ▀   ▀▀▀ ▀▀▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Power Management ──
  # PPD sustituye a TLP: permite cambiar de perfil en caliente
  # (powerprofilesctl cycle), necesario para el botón de Waybar.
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
  boot.kernel.sysctl."vm.swappiness" = 10;

  # ── Suspensión S3 real en vez de s2idle ──
  boot.kernelParams = [ "mem_sleep_default=deep" ];
}
