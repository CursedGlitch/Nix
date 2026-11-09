{ config, pkgs, inputs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█      █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█ █▀▀      █▀█ █▀█ █▀▀ █ █ █▀█ █▀▀ █▀▀ █▀▀
# █  ▓  ▓░ ▄▀▄      ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓ ▀▀▓      ▓▀  █▀▓ ▓░  ▓▀▄ █▀▓ ▓░█ ▓▀  ▀▀▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀ ▀▀▀      ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs = {
    fish.enable = true;        # dconf configuration database system
    dconf.enable = true;       # Fish shell as an interactive shell option
    wireshark.enable = true;   # Optimize OS performance for gaming
    gamemode.enable = true;    # Run uncompiled dynamic binaries
    nix-ld.enable = true;      # Network Packet analyzer with proper permissions 

    hyprland = {
      enable = true;
      package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
    };        
    
    # ── Gamescope ──
    gamescope = {
      enable = true;
      capSysNice = true;
    };
  };

  # ── Packages ──
  environment.systemPackages = with pkgs; [
 
    # Hardware Control & System Diagnostics 
    brightnessctl   # Control device screen brightness
    lm_sensors      # Hardware health monitoring
    pciutils        # PCI bus configuration inspection
    usbutils        # USB device inspection
    # Archiving & Compression  
    p7zip           # Extracting ZIP archives
    unar            # Extract almost any archive format
    unrar           # Extract RAR archives
    unzip           # Creating ZIP archives
    zip             # Handling 7z and other high-compression archives
    # Downloaders & Network Utilities
    aria2           # Lightweight multi-protocol download utility with resuming s>
    curl            # Command line tool for transferring data with URLs
    lsof            # list open files
    wget            # Non-interactive network downloader for files
    # File Transfer & Sync
    rsync           # Fast, versatile file synchronization tool
    # Mobile Devices, Cameras & Cloud Storage
    exiftool        # Read EXIF metadata from images
    gvfs            # Virtual filesystem Support
    libmtp          # Library for Media Transfer Protocol
    rclone          # Mount cloud storage 
    # Power Management
    acpi            # Display battery status and info
    upower          # Detailed power device enumeration
    tlp             # Advanced power management and battery health
    # Qt Wayland 
    qt6.qtwayland
    qt5.qtwayland

    # Flakes inputs
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.helium-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.bedrock-on-linux.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.hyprfm.packages.${pkgs.system}.default
  ];
}
