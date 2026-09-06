{ config, pkgs, ... }:

{
  # ==========================
  # HOME STATE VERSION
  # ==========================
  home.stateVersion = "26.05";

  # ==========================
  # IMPORTS
  # ==========================
  imports = [
    ../../modules/home/cli
    ../../modules/home/dev
    ../../modules/home/gaming
    ../../modules/home/gui
    ../../modules/home/stream
    ../../modules/home/common.nix
  ];
}
