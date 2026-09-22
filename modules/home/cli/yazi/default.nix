{ config, pkgs, ... }:
# ========================================================================================================
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      ▓ ▓ █▀█ ▀▀█ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▀█▀ █▀▓ ▓▀▀  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀       ▀  ▀ ▀ ▀▀▀ ▀▀▀
# ========================================================================================================
{
  programs.yazi = {
    enable = true;                 # Enable Yazi file manager
    enableFishIntegration = true;  # Enable integration with the Fish shell

   # ==========================
   # PACKAGES
   # ==========================
    package = pkgs.yazi.override {
      extraPackages = with pkgs; [
        ffmpeg          # Multimedia support for video/audio thumbnails
        jq              # Lightweight and flexible command-line JSON processor
        p7zip           # Archive utility for handling 7z and other compressed formats
        poppler-utils   # PDF rendering utilities for document previews
        resvg           # SVG rendering library for crisp image previews
      ];
    };
    
  # ==========================
  # IMPORTS
  # ==========================
    theme = import ./theme.nix;                                             
    settings = import ./yazi.nix;                                            
  };
}
