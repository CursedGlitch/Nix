{ config, pkgs, lib, ... }:
# ─────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀ █ █ █▀█ █▀█ ▀█▀ ▀█▀ █▀█ █▀▄█
# █  ▓  ▓░ ▄▀▄    ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█ █ ▓ ▓▀▄ █▀▓  ▓░  ▓░ █ ▓ █  ▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀  ▀  ▀▀▀ ▀▀▀ ▀  ▀
# ─────────────────────────────────────────────────────────────────────────
{
  # ── Core ──
  nixpkgs.config.allowUnfree = true;
  hardware.enableRedistributableFirmware = true;
  hardware.i2c.enable = true;
  # ── Flakes & Commands ──
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "crowy" ];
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
  boot.loader.systemd-boot.configurationLimit = 10;

  # ── User Configuration ──
  users.users.crowy = {
    isNormalUser = true;
    description = "CursedGlitch";
    extraGroups = [ "wheel" "video" "audio" "storage" "docker" "wireshark" "lp" "i2c" "gamemode" ];
    shell = pkgs.fish;
    # SSH Key
    openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHee+6dXm/I8la39mQtsctBX2tkf2cD1pdglqO+RLGx/ crow@pc" ];
  };

  # ── Console Configuration ──
  console.useXkbConfig = true;
  # ── Network ──
  networking.hostName = "crowy";
  # ── System OOMD ──
  systemd.oomd.enable = true;
  # ── Security ──
  security.pam.services.hyprlock = { };
  # ── Secrets (sops-nix) ──
  sops = {
    defaultSopsFile = ../../secrets/crowy.yaml;
    age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
    secrets.tailscale_auth_key = {
      restartUnits = [ "tailscaled-autoconnect.service" ];
    };
  };
  # ── System Misc ──
  system.stateVersion = "26.05";

  # ── Modules ──
  imports = [

    # Configuration
    ./hardware-configuration.nix
    ./hardware-audio.nix
    ./hardware-bluetooth.nix
    ./hardware-power.nix
    ./locale-fonts.nix
    ./programs-packages.nix
    ./services-security.nix
    ./ssh.nix
    # Programs
    ./eden.nix
    # Home-Manager
    ../../modules/system/amd.nix
    ../../modules/system/sddm.nix
    ../../modules/system/rtc-sync.nix
    ../../modules/home/gaming/steam.nix
  ];
}
