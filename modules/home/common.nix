{ config, pkgs, ... }:

{
  # ==========================
  # HOME VERRSION
  # ==========================
  home.stateVersion = "26.05";
  # Enable Home Manager 
  programs.home-manager.enable = true;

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
    pavucontrol
    networkmanagerapplet
    blueman
    # Typography & Icons
    nerd-fonts.hack
    tela-circle-icon-theme
    # Communication & Messaging
    telegram-desktop
    signal-desktop
    discord
    # Media & Streaming
    spotify
    ani-cli
    mpv
    playerctl
    # Productivity & Office
    obsidian
    qview
    onlyoffice-desktopeditors
    # System Maintenance & Downloads
    bleachbit
    yt-dlp
    qbittorrent
  ];
}
