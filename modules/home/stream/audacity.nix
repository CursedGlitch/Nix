{ pkgs, ... }:

{ 
  # ==========================
  # PROGRAM
  # ==========================
  home.packages = with pkgs; [
    audacity
  ];
}
