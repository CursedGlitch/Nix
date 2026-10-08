{ config, pkgs, inputs, lib, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀ █ █ █▀█ █▀█ ▀█▀ ▀█▀ █▀█ █▀▄█
# █  ▓  ▓░ ▄▀▄      ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█ █ ▓ ▓▀▄ █▀▓  ▓░  ▓░ █ ▓ █  ▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀  ▀  ▀▀▀ ▀▀▀ ▀  ▀
# ========================================================================================================
{
  # Core           
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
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
    packages = with pkgs; [ ];
  };

  environment.variables = {
    MOZ_ENABLE_WAYLAND = "1";
    MOZ_DBUS_REMOTE = "1";
    GST_PLUGIN_SYSTEM_PATH_1_0 = "/run/current-system/sw/lib/gstreamer-1.0";
  };

  # System OOMD
  systemd.oomd = {
    enable = true;
    enableRootSlice = true;
    enableUserSlices = true;
  };

  # Kernel Memory
  boot.kernel.sysctl."vm.swappiness" = 100;

  # Input devices & uinput configuration
  hardware.uinput.enable = true;
  services.udev.extraRules = ''
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="046d", MODE="0660", GROUP="wheel"
    KERNEL=="uinput", MODE="0660", GROUP="wheel", OPTIONS+="static_node=uinput"
  '';  

  # OpenLogi
  programs.openlogi = {
    enable = true;
    launchAtLogin = true;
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
