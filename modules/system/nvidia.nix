{ config, lib, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ █ █ ▀█▀ █▀▄ ▀█▀ █▀█
# █  ▓ █ ▓  ▓░ █ ▓  ▓░ █▀▓
# ▀  ▀ ▀▀  ▀▀▀ ▀▀  ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Allow Proprietary Packages ──
  nixpkgs.config.allowUnfree = true;

  # ── Graphic Support ──
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # ── Load Proprietary NVIDIA Driver ──
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # KMS
    modesetting.enable = true;
    # Power management Configuration
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    # Use Official Proprietary Driver
    open = false;
    # Enable the Nvidia Control Panel
    nvidiaSettings = true;
    # Installs nvidia-vaapi-driver 
    videoAcceleration = true;
    # Select the latest stable Nvidia driver package
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };

  # ── VA-API / NVDEC ──
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
    NVD_BACKEND = "direct";
    MOZ_DISABLE_RDD_SANDBOX = "1";
  };
}
