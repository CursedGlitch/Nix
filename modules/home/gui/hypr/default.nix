{ config, pkgs, isLaptop ? false, ... }:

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
  ] ++ [
    (if isLaptop then ./monitors-laptop.nix else ./monitors-desktop.nix)
  ];
}
