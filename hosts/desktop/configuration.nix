{ config, pkgs, lib, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█      █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀ █ █ █▀█ █▀█ ▀█▀ ▀█▀ █▀█ █▀▄█
# █  ▓  ▓░ ▄▀▄      ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█ █ ▓ ▓▀▄ █▀▓  ▓░  ▓░ █ ▓ █  ▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀  ▀  ▀▀▀ ▀▀▀ ▀  ▀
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
  };

  # ── Console Configuration ──
  console.useXkbConfig = true;

  # ── Session Variables ──
  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
    MOZ_DBUS_REMOTE = "1";
  };

  # ── System OOMD ──
  systemd.oomd.enable = true;

  # ── Security ──
  security.pam.services.hyprlock = {};

  # ── System Misc ──
  system.stateVersion = "26.05";

# ── Imports ──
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
    # Programs 
    ./cisco.nix
    ./eden.nix
    # Home-Manager                     
    ../../modules/system/nvidia.nix
    ../../modules/system/sddm.nix
  ];
}
