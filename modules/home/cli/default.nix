{ config, pkgs, ... }:
# ========================================================================================================
# █▀▀ █   ▀█▀
# ▓░  ▓░   ▓░
# ▀▀▀ ▀▀▀ ▀▀▀
# ========================================================================================================
{
  home.packages = with pkgs; [

    # Tools
    bat         # Cat clone with syntax highlighting and git integration
    curlie      # Frontend for curl that adds ease of use
    delta       # Syntax-highlighting pager for git, diff, and grep 
    duf         # Disk usage/free
    dust        # Du written in Rust for disk usage
    eza         # ls with icons and colors
    fd          # alternative to find
    glow        # Markdown renderer for the terminal
    grc         # Generic colorizer for command-line output
    procs       # ps written in Rust
    ripgrep     # Fast line-oriented search tool that recursively searches directories

    # System & Clipboard          
    cliphist       # Clipboard history manager    
    libnotify      # Library for sending desktop notifications    
    qrencode       # Utility to encode data into QR code images
    wl-clipboard   # Command-line copy/paste utilities for Wayland
    libnotify      # Library for sending desktop notifications

    # Terminal Fun & Visuals
    unimatrix   # Classic Matrix digital rain animation in the terminal
    lavat       # Lava lamp simulation running inside the terminal
    clock-rs    # Modern terminal-based digital clock written in Rust
  ];

  # ==========================
  # IMPORTS 
  # ==========================
  imports = [
    
     # Archive
     ./bat.nix
     ./btop.nix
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
