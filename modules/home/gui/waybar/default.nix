{ config, pkgs, ... }:

{
  # ==========================
  # PROGRAM
  # ==========================
  programs.waybar = {
    enable = true;
    style = ./style.css;
  };
}
