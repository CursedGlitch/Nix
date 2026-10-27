{ config, pkgs, lib, ... }:
# ──────────────────────────────────────────────────────────────────────────────────────────────────────── 
# █ █ █▀█ █▀█▀█ █▀▀   █▀█▀█ █▀█ █▀▄█ █▀█ █▀▀ █▀▀ █▀█
# █▀▓ █ ▓ █   ▓ ▓▀    █   ▓ █▀▓ █  ▓ █▀▓ ▓░█ ▓▀  ▓▀▄
# ▀ ▀ ▀▀▀ ▀   ▀ ▀▀▀   ▀   ▀ ▀ ▀ ▀  ▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Home Manager ──
  programs.home-manager.enable = true;

  # ── Environment Variables ──
  home.sessionVariables = {
    TERM = "xterm-kitty";     # Default terminal emulator variable
    QT_QPA_PLATFORM = "xcb";
  };
  
  # ── XDG User Directories ──
  xdg.userDirs = {
    enable = true;
    createDirectories = true; 
  };

  # ── User Packages ──
  home.packages = with pkgs; [

   # Audio, Network & Bluetooth GUIs
    calcurse               # Calendar and scheduling application in text mode
    bluetui                # Terminal-based Bluetooth manager UI
    impala                 # Terminal UI for managing Wi-Fi networks
    networkmanagerapplet   # System tray for managing network connections 
    pavucontrol            # PulseAudio/PipeWire volume control    
    # Icons
    papirus-icon-theme     # Colorful circular icon theme
    # Communication & Messaging
    discord
    signal-desktop
    telegram-desktop
    zoom-us
    # Media & Streaming
    ani-cli                # Interface to browse and stream anime content
    ffmpeg                 # Record, Convert & stream audio and video 
    mpv                    # Media player
    playerctl              # Controller for media players supporting MPRIS
    spotify
    # Productivity & Office
    obsidian
    onlyoffice-desktopeditors
    qview
    # Security & Applications
    cryptomator 
    proton-vpn
    veracrypt
    # System Maintenance & Downloads
    dua                    # Disk usage analyzer
    bleachbit              # System cleaner to free disk space and privacy manager
    localsend              # File sharing
    lsof                   # list open files
    proton-vpn
    qbittorrent            # Feature-rich BitTorrent client
    usbtree
    yt-dlp
  ];
}
