{ config, pkgs, lib, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ █▀█ █▀█▀█ █▀▀   █▀█▀█ █▀█ █▀▄█ █▀█ █▀▀ █▀▀ █▀█
# █▀▓ █ ▓ █   ▓ ▓▀    █   ▓ █▀▓ █  ▓ █▀▓ ▓░█ ▓▀  ▓▀▄
# ▀ ▀ ▀▀▀ ▀   ▀ ▀▀▀   ▀   ▀ ▀ ▀ ▀  ▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Home Manager ──
  programs.home-manager.enable = true;
  # ── Environment Variables ──
  home.sessionVariables = { TERM = "xterm-kitty"; }; # Default Terminal Emulator

  # ── Secrets ──
  sops = {
    # SSH Age Pass
    age.sshKeyPaths = [ "${config.home.homeDirectory}/.ssh/id_ed25519" ];
    # Encryption File
    defaultSopsFile = ../../secrets/common.yaml;
    secrets.openrouter_api_key = { };
    secrets.sandbase_api_key = { };
    secrets.google_calendar_ics = { };
  };

  # ── XDG User Directories ──
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  # ── Vesktop ──
  programs.vesktop = {
    enable = true;
  };

  # ── Audio ──
  services.easyeffects.enable = true;
  # ── User Packages ──
  home.packages = with pkgs; [

    # Browser
    firefox-devedition
    qutebrowser
    # Audio, Network & Bluetooth GUIs
    calcure              # Calendar & Scheduling
    bluetui              # Bluetooth Manager UI
    headsetcontrol       # Battery/sidetone
    impala               # Terminal UI Wi-Fi Networks
    pavucontrol          # PulseAudio/PipeWire Volume Control
    # Icons
    papirus-icon-theme   # Icon theme
    # Communication & Messaging
    discord              # Voice, video & text communication
    signal-desktop       # Encrypted Messaging
    telegram-desktop     # Telegram Client
    zoom-us              # Video Conferencing
    # Media & Streaming
    ani-cli              # Stream Anime Content
    ffmpeg               # Record, Convert & Stream Audio/Video
    mpv                  # Media Player
    pandoc               # Universal Document Converter
    playerctl            # Controller Media Players
    spotify              # Music streaming Service
    # Productivity & Office
    drawio               # Diagramming & Flowchart Software
    libreoffice-qt       # Office Document
    obsidian             # Note-Taking
    qview                # Image Viewers
    superfile            # Terminal File Manager
    thunderbird          # Email Client
    # Security & Applications
    cryptomator          # Cloud file encryption
    proton-vpn           # VPN
    rustdesk             # remote Desktop
    veracrypt            # Disk Encryption
    # System Maintenance & Downloads
    bpftrace             # High-level Tracing Language for Linux eBPF
    dua                  # Disk Usage Analyzer
    bleachbit            # System Cleaner
    localsend            # File Sharing
    lsof                 # List Open Files
    qbittorrent          # BitTorrent
    testdisk             # Data Recovery & Partition Repair
    usbtree              # USB Device Hierarchy Tree
    yt-dlp               # Media Downloader
  ];
}
