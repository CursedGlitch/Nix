{ config, pkgs, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀      █▀█ █▀█ █   █ █▀▀ █▀█
# █  ▓  ▓░ ▄▀▄      █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀       ▓▀  █ ▓ █ █ ▓ ▓▀  ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀      ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀      ▀   ▀▀▀ ▀▀▀▀▀ ▀▀▀ ▀ ▀
# ========================================================================================================
{
  # Power management
  services.power-profiles-daemon.enable = true;
  services.tlp.enable = false;

  # Compressed RAM swap (opcional)
  zramSwap.enable = false;

  # Kernel memory
  boot.kernel.sysctl."vm.swappiness" = 10;
}
