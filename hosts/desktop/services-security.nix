{ config, pkgs, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █▀▀ █▀▀ █▀█ █ █ ▀█▀ █▀▀ █▀▀ █▀▀      █▀▀ █▀▀ █▀▀ █ █ █▀█ ▀█▀ ▀█▀ ▓ ▓
# █  ▓  ▓░ ▄▀▄      ▀▀▓ ▓▀  ▓▀▄ █ ▓  ▓░ ▓░  ▓▀  ▀▀▓      ▀▀▓ ▓▀  ▓░  █ ▓ ▓▀▄  ▓░  ▓░ ▀█▀
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀▀ ▀▀▀ ▀ ▀ ▀▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀      ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀  ▀   ▀ 
# ========================================================================================================
{
  # Network
  networking.hostName = "crow";  
  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
  };

  networking.wireless.iwd = {
    enable = true;
    settings = {
      General = {
        EnableNetworkConfiguration = false;  
      };
    };
  };

  #Firewall
  networking.firewall = {
    enable = true;
    allowPing = true;
  };

  # Docker & Postgre
  virtualisation.docker = {
    enable = true;
    autoPrune = {
      enable = true;
      flags = [ "--all" "--force" ];   
    };
  };
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_17;
  };

  # Printer
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.tumbler.enable = true;

  # SSD
  services.fstrim.enable = true;
  services.fwupd.enable = true; 
 
  # Authentication & Keyrings 
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;

  # FUSE Support
  programs.fuse.userAllowOther = true;

  # Desktop Portals (XDG)
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-hyprland
    ];
    config = {
      common.default = [ "gtk" ];
      hyprland.default = [ "hyprland" "gtk" ];
    };
  };
}
