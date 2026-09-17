{ config, pkgs, inputs, lib, ... }:

{
  # ==========================
  # IMPORTS 
  # ==========================
  imports = [
    # Configuration
    ./hardware-configuration.nix
    ./hardware-audio.nix
    ./locale-fonts.nix
    ./programs-packages.nix
    ./services-security.nix

    # Programs 
    ./hermes.nix
    ./cisco.nix
  
    # Home-Manager
    ../../modules/system/intel.nix
    ../../modules/system/sddm.nix
    ../../modules/home/gaming/steam.nix
  ];

  # ==========================
  # NIX CONFIG CORE
  # ==========================
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # ==========================
  # BOOTLOADER 
  # ==========================
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.supportedFilesystems = [ "ntfs" "exfat" ];

  # ==========================
  # USER CONFIGURATION
  # ==========================
  users.users.crow = {
    isNormalUser = true;
    description = "CursedGlitch";
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "storage" "docker" "wireshark" "lp" ];
    shell = pkgs.fish;
    packages = with pkgs; [ ];
  };

  # ==========================
  # SYSTEM MISC
  # ==========================
  system.stateVersion = "26.05";
}
