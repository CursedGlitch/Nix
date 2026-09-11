{ config, pkgs, ... }:

{
  # ==========================
  # PROGRAM
  # ==========================
  programs.zathura = {
    enable = true;
    mappings = import ./mappings.nix;
    options = import ./options.nix;
  };
}
