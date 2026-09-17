{ config, pkgs, lib, ... }:
# ==========================
# HOME-MANAGER
# ==========================
{
  # State version
  home.stateVersion = "26.05";
  # Enable Home Manager 
  programs.home-manager.enable = true;

  # Enviroment Variables
  home.sessionVariables = {
    TERM = "xterm-kitty";
  };

  # Cursor Config
  home.pointerCursor = {
    name = "catppuccin-mocha-dark-cursors";
    package = pkgs.catppuccin-cursors.mochaDark;
    size = 28;
    gtk.enable = true;
    x11.enable = true;
    enable = true;
  };
  
  # XDG User Directories
  xdg.userDirs = {
    enable = true;
    createDirectories = true; 
  };

  # System Packages
  home.packages = with pkgs; [

   # Audio, Network & Bluetooth GUIs
    blueman                # GTK-based Bluetooth manager GUI 
    networkmanagerapplet   # System tray for managing network connections 
    pavucontrol            # PulseAudio/PipeWire volume control
    
    # Icons
    tela-circle-icon-theme   # Colorful circular icon theme

    # Communication & Messaging
    discord
    signal-desktop
    telegram-desktop
    zoom-us

    # Media & Streaming
    ani-cli     # Interface to browse and stream anime content
    ffmpeg      # Record, Convert & stream audio and video
    gnugrep     # Implementation of grep text search 
    gnused      # Stream editor for filtering and transforming text 
    mpv         # Media player
    playerctl   # Controller for media players supporting MPRIS
    spotify

    # Productivity & Office
    obsidian
    onlyoffice-desktopeditors
    qview

    # System Maintenance & Downloads
    bleachbit
    localsend
    proton-vpn
    qbittorrent
    yt-dlp
  ];
}
   
