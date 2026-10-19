{ config, pkgs, inputs, lib, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀ █ █ █▀█ █▀█ ▀█▀ ▀█▀ █▀█ █▀▄█
# █  ▓  ▓░ ▄▀▄      ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█ █ ▓ ▓▀▄ █▀▓  ▓░  ▓░ █ ▓ █  ▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀  ▀  ▀▀▀ ▀▀▀ ▀  ▀
# ========================================================================================================
{
  # Core           
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "crow" ];
  }; 
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 3d";
  };

  # BootLoader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # User Configuration
  users.users.crow = {
    isNormalUser = true;
    description = "CursedGlitch";
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "storage" "docker" "wireshark" "lp" ];
    shell = pkgs.fish;
  };

  # Session Variables
  environment.variables = {
    MOZ_ENABLE_WAYLAND = "1";
    MOZ_DBUS_REMOTE = "1";
  };

  # System OOMD
  systemd.oomd = {
    enable = true;
    enableRootSlice = true;
    enableUserSlices = true;
  };

  # System Misc
  system.stateVersion = "26.05";

  # ==========================
  # IMPORTS 
  # ==========================
  imports = [

    # Configuration
    ./disks.nix
    ./hardware-configuration.nix
    ./hardware-audio.nix
    ./hardware-bluetooth.nix
    ./hardware-power.nix
    ./locale-fonts.nix
    ./programs-packages.nix
    ./services-security.nix

    # Programs 
    ./cisco.nix
    ./eden.nix
    ./hermes.nix

    # Home-Manager                     
    ../../modules/system/nvidia.nix
    ../../modules/system/sddm.nix
    ../../modules/home/gaming/steam.nix
  ];
}
