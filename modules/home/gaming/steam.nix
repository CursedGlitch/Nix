{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ ▀█▀ █▀▀ █▀█ █▀█▀█
# ▀▀▓  ▓░ ▓▀  █▀▓ █   ▓
# ▀▀▀  ▀  ▀▀▀ ▀ ▀ ▀   ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Programs ──
  programs.steam = {
    enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];

    protontricks.enable = true;

    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
}
