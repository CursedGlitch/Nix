{ config, lib, pkgs, ... }:

{
  # Allow Proprietary Packages 
  nixpkgs.config.allowUnfree = true;

  # 32-bit Support
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      cudaPackages.cudatoolkit
    ];
  };

  # Load Proprietary NVIDIA Driver
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # Modesetting 
    modesetting.enable = true;
    # Power management Configuration 
    powerManagement.enable = false;
    powerManagement.finegrained = false;

    # Use Official Proprietary Driver
    open = false;

    # Enable the Nvidia Control Panel
    nvidiaSettings = true;

    # Force Reduce screen tearing
    forceFullCompositionPipeline = true;

    # Select the latest stable Nvidia driver package
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };

  # Essential environment Variables 
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";          # Video acceleration driver
    XDG_SESSION_TYPE = "wayland";          # Force Wayland session 
    GBM_BACKEND = "nvidia-drm";            # GBM backend for Nvidia buffers
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";  # OpenGL vendor library
    NIXOS_OZONE_WL = "1";                  # Wayland support 
  };
}
