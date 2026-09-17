{ config, pkgs, ... }:

{
  networking.hostName = "crow";
  networking.networkmanager.enable = true;
  networking.firewall = {
    enable = true;
    allowPing = true;
  };

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = true;
    };
  };

  virtualisation.docker = {
    enable = true;
    autoPrune.enable = true; 
  };
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_15;
  };

  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.tumbler.enable = true; 

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;
}
