{ config, pkgs, inputs, ... }:
# ─────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█ █▀▀    █▀█ █▀█ █▀▀ █ █ █▀█ █▀▀ █▀▀ █▀▀
# █  ▓  ▓░ ▄▀▄    ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓ ▀▀▓    ▓▀  █▀▓ ▓░  ▓▀▄ █▀▓ ▓░█ ▓▀  ▀▀▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀ ▀▀▀    ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────
{
  programs = {
    fish.enable = true;        # Fish shell as an interactive shell option
    dconf.enable = true;       # dconf configuration database system
    wireshark.enable = true;   # Network Packet analyzer
    gamemode.enable = true;    # Optimize OS performance for gaming
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc
        zlib
        openssl
        curl
        glib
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
    radeontop                  # AMD iGPU load
    inxi                       # Hardware summary
    libva-utils                # Verify VA-API (radeonsi)
    lm_sensors                 # Hardware health monitoring
    nix-tree                   # Inspect store closures
    nvd                        # Diff between system generations
    pciutils                   # PCI bus configuration inspection
    smartmontools              # SSD health
    usbutils                   # USB device inspection
    vulkan-tools               # Vulkan support
    # Thermal & power diagnostics
    s-tui                      # CPU temp/freq/power TUI
    powertop                   # Consumption Measurement (not auto-tune with TLP)
    # Secrets
    sops                       # Secure secrets management
    age                        # Modern encryption tool
    ssh-to-age                 # Convert SSH keys to age keys
    # Archiving & Compression
    p7zip                      # Extracting ZIP archives
    unar                       # Extract almost any archive format
    unrar                      # Extract RAR archives
    unzip                      # Creating ZIP archives
    zip                        # Handling 7z and other high-compression archives
    # Downloaders & Network Utilities
    aria2                      # Multi-protocol download utility with resuming
    curl                       # Command line tool for transferring data
    wget                       # Non-interactive network downloader for files
    # File Transfer & Sync
    rsync                      # Fast, versatile file synchronization tool
    # Mobile Devices, Cameras & Cloud Storage
    exiftool                   # Read EXIF metadata from images
    gvfs                       # Virtual filesystem Support
    libmtp                     # Library for Media Transfer Protocol
    rclone                     # Mount cloud storage
    # Power Management
    acpi                       # Display battery status and info
    # Qt Wayland
    qt6.qtwayland
    qt5.qtwayland

    # Flakes inputs
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.helium-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.bedrock-on-linux.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.hyprfm.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
