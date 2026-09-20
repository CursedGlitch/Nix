{ config, pkgs, ... }:

{ 
  # ==========================
  # IMPORTS
  # ==========================
  imports = [
    ./animations.nix
    ./binds.nix
    ./envs.nix
    ./execs.nix
    ./general.nix
    ./hyprland.nix
    ./hyprlock.nix
    ./input.nix
    ./window-rules.nix
    ./monitors-desktop.nix
  ];
}
