{ config, pkgs, ... }:

{
  # ==========================
  # PROGRAM
  # ==========================
  programs.waybar = {
    enable = true;
    style = ./style.css;
  };

  xdg.configFile."waybar/config".source = ./config.jsonc;
}
