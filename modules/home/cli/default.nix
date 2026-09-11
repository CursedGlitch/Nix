{ config, pkgs, ... }:

{
  # ==========================
  # PACKAGES 
  # ==========================
  home.packages = with pkgs; [
   
  # CLI 
    duf
    dust
    delta
    curlie
    procs
    
    # Utilities & Tools
    eza
    wl-clipboard
    libnotify
  ];

  # ==========================
  # IMPORTS 
  # ==========================
  imports = [
     ./btop.nix
     ./cava.nix
     ./fastfetch.nix
     ./fish.nix
     ./git.nix
     ./starship.nix
     ./yazi
  ];
}
