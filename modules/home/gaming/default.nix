{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █▀█ █▀█▀█ ▀█▀ █▀▄█ █▀▀
# ▓░█ █▀▓ █   ▓  ▓░ █  ▓ ▓░█
# ▀▀▀ ▀ ▀ ▀   ▀ ▀▀▀ ▀  ▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  home.packages = with pkgs; [
    protonup-qt   # Tool to install and manage Proton-GE for Steam and other launchers
    mangohud      # Overlay for monitoring FPS, temperatures, CPU/GPU load in games
  ];

  # ── Imports ──
  imports = [
    ./osu.nix     
  ];
}
