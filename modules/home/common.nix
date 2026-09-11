{ config, pkgs, ... }:

{
  # ==========================
  # HOME VERSION
  # ==========================
  home.stateVersion = "26.05";
  # Enable Home Manager 
  programs.home-manager.enable = true;

  # ==========================
  # ENVIRONMENT VARIABLES
  # ==========================
  home.sessionVariables = {
    TERM = "xterm-kitty";
  };

  # ==========================
  # FONT
  # ==========================
  fonts.fontconfig.enable = true;

  # ==========================
  # CURSOR CONFIGURATION
  # ==========================
  home.pointerCursor = {
    name = "catppuccin-mocha-dark-cursors";
    package = pkgs.catppuccin-cursors.mochaDark;
    size = 28;
    gtk.enable = true;
    x11.enable = true;
    enable = true;
  };
  # ==========================
  # XDG USER DIRECTORIES
  # ==========================
  xdg.userDirs = {
    enable = true;
    createDirectories = true; 
  };

  # ==========================
  # GENERAL SYSTEM PACKAGES
  # ==========================
  home.packages = with pkgs; [
    # Audio, Network & Bluetooth GUIs
    blueman
    networkmanagerapplet
    pavucontrol
    
    # Typography & Icons
    nerd-fonts.hack
    tela-circle-icon-theme

    # Communication & Messaging
    discord
    signal-desktop
    telegram-desktop
    zoom-us

    # Media & Streaming
    ani-cli
    ffmpeg
    gnugrep
    gnused
    mpv
    playerctl
    spotify

    # Productivity & Office
    obsidian
    onlyoffice-desktopeditors
    qview

    # System Maintenance & Downloads
    bleachbit
    qbittorrent
    yt-dlp
  ];
}
