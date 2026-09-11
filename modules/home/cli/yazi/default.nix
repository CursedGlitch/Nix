{ config, pkgs, ... }:

{
  # ==========================
  # PROGRAM
  # ==========================
  programs.yazi = {
    enable = true;
    enableFishIntegration = true;

   # ==========================
   # PACKAGES
   # ==========================
    package = pkgs.yazi.override {
      extraPackages = with pkgs; [
        ffmpeg
        p7zip
        jq
        poppler-utils
        fd
        ripgrep
        resvg
      ];
    };
    
  # ==========================
  # IMPORTS
  # ==========================
    theme = import ./theme.nix;
    settings = import ./yazi.nix;
  };
}
