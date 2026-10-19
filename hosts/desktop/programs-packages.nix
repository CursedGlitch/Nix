{ config, pkgs, inputs, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█ █▀▀      █▀█ █▀█ █▀▀ █ █ █▀█ █▀▀ █▀▀ █▀▀
# █  ▓  ▓░ ▄▀▄      ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓ ▀▀▓      ▓▀  █▀▓ ▓░  ▓▀▄ █▀▓ ▓░█ ▓▀  ▀▀▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀ ▀▀▀      ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀
# ========================================================================================================
{
  programs.fish.enable = true;        # Fish shell as an interactive shell option
  programs.hyprland.enable = true;    # Hyprland Wayland compositor/window manager
  programs.dconf.enable = true;       # dconf configuration database system 
  programs.wireshark.enable = true;   # Wireshark network packet analyzer with proper permissions
  programs.gamemode.enable = true;    # GameMode to optimize OS performance for gaming

  # Packages
  environment.systemPackages = with pkgs; [
 
    # Hardware Control & System Diagnostics 
    brightnessctl   # Control device screen brightness
    lm_sensors      # Hardware health monitoring
    pciutils        # PCI bus configuration inspection
    usbutils        # USB device inspection

    # Archiving & Compression  
    p7zip       # Extracting ZIP archives
    p7zip-rar   # Extracting RAR archives
    unzip       # Creating ZIP archives
    zip         # Handling 7z and other high-compression archives
    
    # Network & Web Tools 
    curl   # Command line tool for transferring data with URLs
    wget   # Non-interactive network downloader for files
    
    # Security & Applications 
    proton-vpn
    veracrypt

    # Qt Wayland 
    qt6.qtwayland
    qt5.qtwayland
    
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.helium-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
