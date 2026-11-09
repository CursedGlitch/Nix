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
    TERM = "xterm-kitty";      # Default terminal emulator variable
    QT_QPA_PLATFORM = "xcb";   # Set Qt platform to XCB for compatibility
  };
  
  # ── XDG User Directories ──
  xdg.userDirs = {
    enable = true;
    createDirectories = true; 
  };

  programs.vesktop = {
    enable = true;
  }; 

  # ── User Packages ──
  home.packages = with pkgs; [

   # Audio, Network & Bluetooth GUIs
    calcurse                    # Calendar and scheduling application 
    bluetui                     # Bluetooth manager UI
    impala                      # Terminal UI Wi-Fi networks
    networkmanagerapplet        # System tray Network connections 
    pavucontrol                 # PulseAudio/PipeWire volume control    
    # Icons
    papirus-icon-theme          # Colorful circular icon theme
    # Communication & Messaging
    discord                     # Voice, video, and text communication service
    signal-desktop              # Encrypted messaging application
    telegram-desktop            # Telegram Client
    zoom-us                     # Video conferencing software
    # Media & Streaming
    ani-cli                     # Browse and stream anime content
    ffmpeg                      # Record, Convert & stream audio and video 
    mpv                         # Media player
    playerctl                   # Controller for media players 
    spotify                     # Music streaming service
    # Productivity & Office
    libreoffice-qt              # Office Document
    obsidian                    # Note-taking application
    qview                       # Image viewer
    thunderbird                 # Email Client
    # Security & Applications
    cryptomator                 # Client-side cloud file encryption
    proton-vpn                  # VPN client 
    veracrypt                   # Disk encryption software
    # System Maintenance & Downloads
    dua                         # Disk usage analyzer
    bleachbit                   # System cleaner 
    localsend                   # File sharing
    lsof                        # list open files
    qbittorrent                 # BitTorrent client
    usbtree                     # Display USB device hierarchy tree
    yt-dlp                      # Command-line media downloader
  ];
}
