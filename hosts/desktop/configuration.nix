{ config, pkgs, inputs, lib, ... }:

{
  # ==========================
  # IMPORTS
  # ==========================
  imports = [
    ./hardware-configuration.nix
    ../../modules/system/nvidia.nix
    ../../modules/system/sddm.nix
    ../../modules/home/gaming/steam.nix
    
    # Optional modules
    inputs.hermes-agent.nixosModules.default
  ];

  # ==========================
  # BOOTLOADER & FILESYSTEMS
  # ==========================
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.supportedFilesystems = [ "ntfs" "exfat" ];

  # ==========================
  # NETWORKING
  # ==========================
  networking.hostName = "crow";
  networking.networkmanager.enable = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  # ==========================
  # TIME & LOCALIZATION
  # ==========================
  time.timeZone = "America/Caracas";
  time.hardwareClockInLocalTime = false;
  services.timesyncd.enable = true;

  # ==========================
  # BLUETOOTH
  # ==========================
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  # ==========================
  # AUDIO 
  # ==========================
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # ==========================
  # PROGRAMS & SHELL
  # ==========================
  programs.fish.enable = true;
  programs.hyprland.enable = true;
  programs.dconf.enable = true;
  programs.wireshark.enable = true;

  # ==========================
  # KEYBOARD 
  # ==========================
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # ==========================
  # PRINTING & SERVICES
  # ==========================
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };

  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.tumbler.enable = true; 

  # ==========================
  # PERFORMANCE & VIRTUALIZATION
  # ==========================
  zramSwap.enable = true; 

  # ==========================
  # VIRTUALIZATION
  # ==========================
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = true; 
  };

  # Keyring integration for auto-unlocking passwords/sessions
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;

  # ==========================
  # FILE SYSTEMS
  # ==========================
  # Games Drive 
  fileSystems."/mnt/games" = {
    device = "/dev/disk/by-uuid/DCD8E915D8E8EEA8";
    fsType = "ntfs3";
    options = [ "nofail" "uid=1000" "gid=100" "rw" "force" "iocharset=utf8" ];
  };
  # Windows Partition
  fileSystems."/mnt/windows" = {
    device = "/dev/disk/by-uuid/D0AA3CAEAA3C92C8";
    fsType = "ntfs-3g";
    options = [ "nofail" "uid=1000" "gid=100" "rw" ];
  }; 
  fileSystems."/mnt/windows-extra" = {
    device = "/dev/disk/by-uuid/2E40BA8840BA5675";
    fsType = "ntfs-3g";
    options = [ "nofail" "uid=1000" "gid=100" "rw" ];
  };

  # ==========================
  # SYSTEM PACKAGES
  # ==========================
  environment.systemPackages = with pkgs; [
    # Core utilities & compression
    unzip
    zip
    p7zip
    wget
    curl

    # System monitoring & hardware info
    lm_sensors
    pciutils
    usbutils
    
    # VPN & browser
    proton-vpn
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  services.hermes-agent = {
   enable = true;
    settings = {
      model.default = "anthropic/claude-sonnet-4";
    };
    addToSystemPackages = true;
  };

  # ==========================
  # USER CONFIGURATION
  # ==========================
  users.users.crow = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "storage" "docker" "wireshark" "lp" ];
    shell = pkgs.fish;
  };

  # ==========================
  # SYSTEM STATE VERSION
  # ==========================
  system.stateVersion = "26.05";
}
