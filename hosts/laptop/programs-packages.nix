{ config, pkgs, inputs, ... }:

{
  programs.fish.enable = true;  
  programs.hyprland.enable = true; 
  programs.dconf.enable = true;
  programs.wireshark.enable = true;
  programs.gamemode.enable = true;

  environment.systemPackages = with pkgs; [
    brightnessctl
    unzip
    zip
    p7zip
    wget
    curl
    lm_sensors
    pciutils
    usbutils
    proton-vpn
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
