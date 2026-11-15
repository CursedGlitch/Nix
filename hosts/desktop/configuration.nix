{ config, pkgs, lib, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀ █ █ █▀█ █▀█ ▀█▀ ▀█▀ █▀█ █▀▄█
# █  ▓  ▓░ ▄▀▄    ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█ █ ▓ ▓▀▄ █▀▓  ▓░  ▓░ █ ▓ █  ▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀  ▀  ▀▀▀ ▀▀▀ ▀  ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Core ──           
  nixpkgs.config.allowUnfree = true;
  hardware.enableRedistributableFirmware = true;
  hardware.i2c.enable = true;  
  # ── Flakes & Commands ──
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "crow" ];
  }; 
  # ── Garbage Collection ──
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 3d";
  };

  # ── BootLoader ──
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ── User Configuration ──
  users.users.crow = {
    isNormalUser = true;
    description = "CursedGlitch";
    extraGroups = [ "wheel" "video" "audio" "storage" "docker" "wireshark" "lp" "i2c" "gamemode" ];
    shell = pkgs.fish;
    # SSH Key
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIXF7ywCDpdM9Irnc7HzFhQe2QqbK/bHMrV/RoVuZnKV crowy@laptop"
    ];
  };

  # ── Console Configuration ──
  console.useXkbConfig = true;
 
  # ── Network ──
  networking.hostName = "crow";

  # ── System OOMD ──
  systemd.oomd.enable = true;

  # ── Security ──
  security.pam.services.hyprlock = {};

  # ── OpenLogi ──
  programs.openlogi.enable = true;

  # ── System Misc ──
  system.stateVersion = "26.05";

  # ── Modules ──
  imports = [

    # Configuration
    ./disks.nix
    ./hardware-configuration.nix
    ./hardware-audio.nix
    ./hardware-bluetooth.nix
    ./hardware-power.nix
    ./locale-fonts.nix
    ./programs-packages.nix
    ./services-security.nix
    ./ssh.nix 
    # Programs 
    ./cisco.nix
    ./eden.nix
    # Home-Manager                     
    ../../modules/system/nvidia.nix
    ../../modules/system/sddm.nix
    ../../modules/home/gaming/steam.nix
  ];
}
