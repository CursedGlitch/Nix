{ config, pkgs, ... }:

{
  # ==========================
  # PACKAGES 
  # ==========================
  home.packages = with pkgs; [

    # CLI 
    curlie
    delta
    duf
    dust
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
     ./fish.nix
     ./git.nix
     ./starship.nix
     ./fastfetch
     ./yazi
  ];
}
