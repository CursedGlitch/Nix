{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█      █▀▀ █▀▀ █▀█ █ █ ▀█▀ █▀▀ █▀▀ █▀▀
# █  ▓  ▓░ ▄▀▄      ▀▀▓ ▓▀  ▓▀▄ █ ▓  ▓░ ▓░  ▓▀  ▀▀▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀▀ ▀▀▀ ▀ ▀ ▀▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Docker ──
  virtualisation.docker = {
    enable = true;
    autoPrune = {
      enable = true;
      flags = [ "--filter" "until=24h" ];
    };
  };
  # ── Postgre ──
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_18;
    ensureDatabases = [ "crow" ];
    ensureUsers = [
      {
        name = "crow";
        ensureDBOwnership = true;
      }
    ];
  };

  # ── Desktop Integration ──
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.tumbler.enable = true;

  # ── SSD ──
  services.fstrim.enable = true;
  services.fwupd.enable = true;
  services.smartd = {
    enable = true;
    notifications.wall.enable = true;
  };
  services.btrfs.autoScrub = {
    enable = true;
    interval = "weekly";
    fileSystems = [ "/" ];
  };

  # ── Authentication & Keyrings ──
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;
  security.pam.services.hyprlock = { };
  # ── FUSE Support ──
  programs.fuse.userAllowOther = true;
  # ── Desktop Portals (XDG) ──
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config = {
      common.default = [ "gtk" ];
      hyprland.default = [ "hyprland" "gtk" ];
    };
  };
}
