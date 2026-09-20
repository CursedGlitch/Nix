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

  # Allow proprietary/unfree packages
  nixpkgs.config.allowUnfree = true;
  # Enable Experimental Nix features
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  # Automatically optimize the Nix store
  nix.settings.auto-optimise-store = true;
  # Configure Garbage Collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # ==========================
  # BOOTLOADER 
  # ==========================
  
  # Systemd-boot EFI bootloader
  boot.loader.systemd-boot.enable = true;
  # Allow the bootloader to touch EFI variables
  boot.loader.efi.canTouchEfiVariables = true;
  # Support additional file systems (NTFS and exFAT)
  boot.supportedFilesystems = [ "ntfs" "exfat" ];

  # ==========================
  # USER CONFIGURATION
  # ==========================
  
  # User Settings crow
  users.users.crow = {
    isNormalUser = true;
    description = "CursedGlitch";
    # Permission groups
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "storage" "docker" "wireshark" "lp" ];
    shell = pkgs.fish; # Fish Default Shell
    packages = with pkgs; [ ];
  };

  # ==========================
  # VERSION
  # ==========================
  system.stateVersion = "26.05";
}
