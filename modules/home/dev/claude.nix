{ config, pkgs, ... }:

{
  # ==========================
  # PROGRAM
  # ==========================
  home.packages = with pkgs; [
    claude-code
  ];
}
