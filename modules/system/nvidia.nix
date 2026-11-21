{ config, lib, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ █ █ ▀█▀ █▀▄ ▀█▀ █▀█
# █  ▓ █ ▓  ▓░ █ ▓  ▓░ █▀▓
# ▀  ▀ ▀▀  ▀▀▀ ▀▀  ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Allow Proprietary Packages ──
  nixpkgs.config.allowUnfree = true;

  # ── Graphic Support ──
  hardware.graphics = {
    enable = true;
    enable32Bit = true; 
    extraPackages = with pkgs; [ 
      nvidia-vaapi-driver 
      config.boot.kernelPackages.nvidiaPackages.latest
    ];
  };

  # ── Load Proprietary NVIDIA Driver ──
  services.xserver.videoDrivers = [ "nvidia" ];
 
  hardware.nvidia = {
       
    #KMS
    modesetting.enable = true;
    # Power management Configuration 
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    # Use Official Proprietary Driver
    open = false;
    # Enable the Nvidia Control Panel
    nvidiaSettings = true;
    # Select the latest stable Nvidia driver package
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };
}
