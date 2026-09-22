{ pkgs, ... }:
# ========================================================================================================
# █▀▀ █▀█ █▀█▀█ ▀█▀ █▀▄█ █▀▀
# ▓░█ █▀▓ █   ▓  ▓░ █  ▓ ▓░█
# ▀▀▀ ▀ ▀ ▀   ▀ ▀▀▀ ▀  ▀ ▀▀▀
# ========================================================================================================
{
  home.packages = with pkgs; [
    protonup-qt   # Tool to install and manage Proton-GE for Steam and other launchers
    mangohud      # Overlay for monitoring FPS, temperatures, CPU/GPU load in games
    gamemode      # Daemon/lib that optimizes system performance on demand for games
    gamescope     # Micro-compositor optimized for gaming 
  ];

  # ==========================
  # IMPORTS
  # ==========================
  imports = [
    ./osu.nix     
  ];
}
