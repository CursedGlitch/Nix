{ config, pkgs, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █▀▀ █▀▀ █▀█ █ █ ▀█▀ █▀▀ █▀▀ █▀▀      █▀▀ █▀▀ █▀▀ █ █ █▀█ ▀█▀ ▀█▀ ▓ ▓
# █  ▓  ▓░ ▄▀▄      ▀▀▓ ▓▀  ▓▀▄ █ ▓  ▓░ ▓░  ▓▀  ▀▀▓      ▀▀▓ ▓▀  ▓░  █ ▓ ▓▀▄  ▓░  ▓░ ▀█▀
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀▀ ▀▀▀ ▀ ▀ ▀▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀      ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀  ▀   ▀ 
# ========================================================================================================
{
  # Network
  networking.hostName = "crow";
  networking.networkmanager.enable = false;
  networking.wireless.iwd.enable = true;

  #Firewall
  networking.firewall = {
    enable = true;
    allowPing = true;
  };

  # SSH
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = true;
    };
  };

  # Docker & Postgre
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = true; 
  };
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_15;
  };

  # Printer
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.tumbler.enable = true; 
 
  # Authentication & Keyrings 
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;

  # Desktop Portals (XDG)
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-hyprland
    ];
  };
}
