{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀▀ █▀▀ █▀█ █ █ ▀█▀ █▀▀ █▀▀ █▀▀    █▀▀ █▀▀ █▀▀ █ █ █▀█ ▀█▀ ▀█▀ ▓ ▓
# █  ▓  ▓░ ▄▀▄    ▀▀▓ ▓▀  ▓▀▄ █ ▓  ▓░ ▓░  ▓▀  ▀▀▓    ▀▀▓ ▓▀  ▓░  █ ▓ ▓▀▄  ▓░  ▓░ ▀█▀
# ▀  ▀ ▀▀▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀ ▀ ▀▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀    ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀  ▀   ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Network ──
  networking.networkmanager.enable = false;
  networking.wireless.iwd = {
    enable = true;
    settings = {
      General = {
        EnableNetworkConfiguration = true;
      };
    };
  };

  # ── Firewall ──
  networking.firewall = {
    enable = true;
    allowPing = true;
    checkReversePath = "loose";
  };

  # ── Docker ──
  virtualisation.docker = {
    enable = true;
    autoPrune = {
      enable = true;
      flags = [
        "--filter"
        "until=24h"
      ];
    };
  };

  # ── Postgre ──
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_17;
    ensureDatabases = [ "crow" ];
    ensureUsers = [{
        name = "crow";
        ensureDBOwnership = true;
      }
    ];
  };

  # ── Printer ──
  services.printing.enable = true;
  services.printing.browsed.enable = false;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    nssmdns6 = true;
    openFirewall = true;
  };
  hardware.printers = {
    ensureDefaultPrinter = "HP_Smart_Tank_580-590_series";
    ensurePrinters = [
      {
        name = "HP_Smart_Tank_580-590_series";
        location = "Home";
        deviceUri = "ipp://HP644ED78F0B6A.local:631/ipp/print?waitprinter=false&waitjob=false";
        model = "everywhere";
      }
    ];
  };

  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.tumbler.enable = true;

  # ── SSD ──
  services.fstrim.enable = true;
  services.fwupd.enable = true;
  services.btrfs.autoScrub = {
    enable = true;
    interval = "weekly";
    fileSystems = [ "/" ];
  };

  # ── Authentication & Keyrings ──
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;

  # ── FUSE Support ──
  programs.fuse.userAllowOther = true;

  # ── Desktop Portals (XDG) ──
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      common.default = [ "gtk" ];
      hyprland.default = [ "hyprland" "gtk" ];
    };
  };
}
