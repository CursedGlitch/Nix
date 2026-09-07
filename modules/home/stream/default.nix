{ pkgs, ... }:

{
  # ==========================
  # IMPORTS 
  # ==========================
  imports = [
    ./obs.nix
    ./davinci.nix
    ./audacity.nix
  ];
}
