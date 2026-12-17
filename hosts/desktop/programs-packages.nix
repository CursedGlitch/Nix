{ pkgs, inputs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█ █▀▀    █▀█ █▀█ █▀▀ █ █ █▀█ █▀▀ █▀▀ █▀▀
# █  ▓  ▓░ ▄▀▄    ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓ ▀▀▓    ▓▀  █▀▓ ▓░  ▓▀▄ █▀▓ ▓░█ ▓▀  ▀▀▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀ ▀▀▀    ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs = {
    fish.enable = true;        # Fish shell as an interactive shell option
    dconf.enable = true;       # dconf configuration database system
    wireshark.enable = true;   # Network Packet analyzer with proper permissions
    gamemode.enable = true;    # Optimize OS performance for gaming
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        zlib
        openssl.out
        curl.out
        glib.out
      ];
    };

    hyprland = {
      enable = true;
      package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      portalPackage =
        inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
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
    brightnessctl              # Control device screen brightness
    gnome-disk-utility         # SMART and mounts GUI
    inxi                       # Hardware summary
    lm_sensors                 # Hardware health monitoring
    pciutils                   # PCI bus configuration inspection
    smartmontools              # SSD health
    usbutils                   # USB device inspection
    vulkan-tools               # Vulkan support
    # Secrets
    sops                       # Secure secrets management
    age                        # Modern encryption tool
    ssh-to-age                 # Convert SSH keys to age keys
    # Archiving & Compression
    p7zip                      # Handles 7z and other high-compression formats
    unar                       # Extract almost any archive format
    unrar                      # Extract RAR archives
    unzip                      # Extract ZIP archives
    zip                        # Create ZIP archives
    # Downloaders & Network Utilities
    aria2                      # Multi-protocol download utility with resuming
    curl                       # Command line tool for transferring data with URLs
    wget                       # Non-interactive network downloader for files
    # File Transfer & Sync
    rsync                      # Fast, versatile file synchronization tool
    # Mobile Devices, Cameras & Cloud Storage
    exiftool                   # Read EXIF metadata from images
    libmtp                     # Library for Media Transfer Protocol
    rclone                     # Mount cloud storage
    # Qt Wayland platform plugin
    qt5.qtwayland
    qt6.qtwayland

    # ── Flakes inputs ──
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.helium-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.bedrock-on-linux.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.hyprfm.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
