{ config, pkgs, ... }:

{ 
  # ==========================
  # PROGRAM
  # ==========================
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
}
