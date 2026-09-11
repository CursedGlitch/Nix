{ pkgs, ... }:

{ 
  # ==========================
  # PROGRAM
  # ==========================
  home.packages = with pkgs; [
    anydesk
  ];
}
