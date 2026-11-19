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
    TERM = "xterm-kitty"; # Default terminal emulator variable
    QT_QPA_PLATFORM = "xcb"; # Set Qt platform to XCB for compatibility
  };

  # ── Secrets ──
  sops = {
    # Clave SSH del usuario (sin passphrase) usada como identidad age
    age.sshKeyPaths = [ "${config.home.homeDirectory}/.ssh/id_ed25519" ];
    # Archivo cifrado compartido por ambos hosts
    defaultSopsFile = ../../secrets/common.yaml;
    secrets.openrouter_api_key = { };
    # URL secreta (formato iCal) del calendario de Google
    secrets.google_calendar_ics = { };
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
    calcure # Calendar and scheduling application
    bluetui # Bluetooth manager UI
    impala # Terminal UI Wi-Fi networks
    pavucontrol # PulseAudio/PipeWire volume control
    # Icons
    papirus-icon-theme # Colorful circular icon theme
    # Communication & Messaging
    discord # Voice, video, and text communication service
    signal-desktop # Encrypted messaging application
    telegram-desktop # Telegram Client
    zoom-us # Video conferencing software
    # Media & Streaming
    ani-cli # Browse and stream anime content
    ffmpeg # Record, Convert & stream audio and video
    mpv # Media player
    playerctl # Controller for media players
    spotify # Music streaming service
    # Productivity & Office
    libreoffice-qt # Office Document
    obsidian # Note-taking application
    qview # Image viewers
    superfile
    thunderbird # Email Client
    # Security & Applications
    cryptomator # Client-side cloud file encryption
    proton-vpn # VPN client
    rustdesk
    veracrypt # Disk encryption software
    # System Maintenance & Downloads
    dua # Disk usage analyzer
    bleachbit # System cleaner
    localsend # File sharing
    lsof # list open files
    qbittorrent # BitTorrent client
    usbtree # Display USB device hierarchy tree
    yt-dlp # Command-line media downloader
  ];
}
