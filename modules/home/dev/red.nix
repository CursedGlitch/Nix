{ pkgs, ... }:

{
  # ==========================
  # PROGRAM
  # ==========================
  home.packages = with pkgs; [
    nmap
    tcpdump
    whois
    zoom-us
  ];
}
