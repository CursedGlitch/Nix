{ ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀    █▀█ █▀█ █   █ █▀▀ █▀█
# █  ▓  ▓░ ▄▀▄    █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀     ▓▀  █ ▓ █ █ ▓ ▓▀  ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀    ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀    ▀   ▀▀▀ ▀▀▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────

{
  # ── Power management ──
  services.power-profiles-daemon.enable = true; # Power-profiles-daemon for power profile management

  # ── Kernel memory ──
  boot.kernel.sysctl."vm.swappiness" = 10; # Lower swappiness to prefer RAM over swap space

  # ── Hibernación ──
  boot.resumeDevice = "/dev/disk/by-uuid/5ca66a92-8dac-4708-8105-bce6dc17bff0";
}
