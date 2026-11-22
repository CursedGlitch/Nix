{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █   ▀█▀
# ▓░  ▓░   ▓░
# ▀▀▀ ▀▀▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Packages ──
  home.packages = with pkgs; [

    # Tools
    bat                    # Cat Clone
    curlie                 # Frontend Curl 
    delta                  # Syntax-Highlighting Pager git, diff & grep
    duf                    # Disk usage/free
    dust                   # Du disk usage
    eza                    # ls with icons and colors
    fd                     # Find Alternative
    glow                   # Markdown Renderer
    grc                    # Generic Colorizer Command-Line Output
    procs                  # ps written in Rust
    ripgrep                # Search Tool Directories
    yq                     # Command-Line YAML, JSON, XML, TOML & CSV Processor 
    # NixOS & Hardware
    nix-index              # Index files for nixpkgs
    nix-output-monitor     # Monitor Nix builds and display output
    nix-tree               # Interactive terminal viewer
    nvd                    # Package-level diff tool NixOS / Home Manager generations
    nvtopPackages.nvidia   # GPU load/temperature monitor 
    # System & Clipboard
    chafa                  # Terminal Image Renderer
    cliphist               # Clipboard History Manager
    file                   # Type/MIME entry
    libnotify              # Library Desktop Notifications
    qrencode               # Data into QR Code Images
    wl-clipboard           # Copy/Paste Utilities
    # Terminal Fun & Visuals
    unimatrix              # Matrix Digital Rain
    lavat                  # Lava Lamp
    clock-rs               # Digital Clock 
  ];

  # ── Modules ──
  imports = [

    # Archive
    ./bat.nix
    ./btop.nix
    ./calcure.nix
    ./cava.nix
    ./fish.nix
    ./git.nix
    ./starship.nix
    # Folders
    ./fastfetch
    ./fresh
    ./yazi
  ];
}
