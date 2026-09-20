{ pkgs, ... }:

{
  # ==========================
  # IMPORTS
  # ==========================
  imports = [
    ./osu.nix
  ];

  # ==========================
  # PACKAGES
  # ==========================
  home.packages = with pkgs; [
    protonup-qt  
    mangohud
    gamemode
    gamescope      
  ];
}
