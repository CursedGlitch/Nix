{ pkgs, ... }:

{
  # ==========================
  # PROGRAM
  # ==========================
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    font = "Hack Nerd Font 12";
    theme = ./rofi-style.rasi;
  };
}
