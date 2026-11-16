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
    bat            # Cat clone                                          
    curlie         # Frontend for curl that adds ease of use
    delta          # Syntax-highlighting pager git, diff, and grep 
    duf            # Disk usage/free
    dust           # Du disk usage
    eza            # ls with icons and colors
    fd             # alternative to find
    glow           # Markdown renderer                 
    grc            # Generic colorizer for command-line output
    procs          # ps written in Rust
    ripgrep        # Search tool that recursively searches directories
    jq
    # System & Clipboard 
    chafa          # Terminal image renderer
    cliphist       # Clipboard history manager    
    file           # Type/MIME entry
    libnotify      # Library for sending desktop notifications    
    qrencode       # Encode data into QR code images
    wl-clipboard   # Command-line copy/paste utilities            
    # Terminal Fun & Visuals
    unimatrix      # Classic Matrix digital rain                       
    lavat          # Lava lamp                                    
    clock-rs       # Digital clock          
  ];

  # ── Imports ──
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
