{ config, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█      █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀      █▀█ █▀█ █   █ █▀▀ █▀█
# █  ▓  ▓░ ▄▀▄      █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀       ▓▀  █ ▓ █ █ ▓ ▓▀  ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀      ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀      ▀   ▀▀▀ ▀▀▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Power management ──
  services.power-profiles-daemon.enable = true;   # Power-profiles-daemon for power profile management
  services.tlp.enable = false;                    # Disable TLP power management daemon to avoid conflicts

  # ── Compressed RAM swap ── 
  zramSwap = {
    enable = false;   
    memoryPercent = 50;
  };

  # ── Kernel memory ──
  boot.kernel.sysctl."vm.swappiness" = 10;        # Lower swappiness to prefer RAM over swap space
}
