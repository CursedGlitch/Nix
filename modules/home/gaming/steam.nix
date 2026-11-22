{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ ▀█▀ █▀▀ █▀█ █▀█▀█
# ▀▀▓  ▓░ ▓▀  █▀▓ █   ▓
# ▀▀▀  ▀  ▀▀▀ ▀ ▀ ▀   ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Programs ──
  programs.steam = {
    enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];

    # ── Proton ──
    protontricks.enable = true;

    # ── Firewall ──
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
}
