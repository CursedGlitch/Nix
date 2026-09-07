{ config, pkgs, isLaptop ? false, ... }:

{
  imports = [
    ./hyprland.nix
    ./binds.nix
    ./animations.nix
    ./envs.nix
    ./execs.nix
    ./general.nix
    ./input.nix
    ./window-rules.nix
  ] ++ [
    (if isLaptop then ./monitors-laptop.nix else ./monitors-desktop.nix)
  ];
}
