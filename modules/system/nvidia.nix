{ config, lib, pkgs, ... }:
# ========================================================================================================
# █▀▄█ █ █ ▀█▀ █▀▄ ▀█▀ █▀█
# █  ▓ █ ▓  ▓░ █ ▓  ▓░ █▀▓
# ▀  ▀ ▀▀  ▀▀▀ ▀▀  ▀▀▀ ▀ ▀
# ========================================================================================================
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
    powerManagement.enable = true;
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

  # Forzar LD_LIBRARY_PATH para evitar conflictos con Pipewire
  environment.variables = {
    LD_LIBRARY_PATH = lib.mkForce "/run/current-system/sw/lib";
  };

  # Essential environment Variables & Wayland/Gamescope fixes
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";          # Video acceleration driver
    XDG_SESSION_TYPE = "wayland";          # Force Wayland session 
    GBM_BACKEND = "nvidia-drm";            # GBM backend for Nvidia buffers
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";  # OpenGL vendor library
    NIXOS_OZONE_WL = "1";                  # Wayland support for Electron apps

    # Video & Audio Fix 
    VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.json";
    SDL_AUDIODRIVER = "pulseaudio";        
    
    # Additional Gamescope & Stability 
    WLR_NO_HARDWARE_CURSORS = "1";         # Avoids Flickering Issues
    SDL_VIDEODRIVER = "wayland";           # Force Wayland SDL2
    CLUTTER_BACKEND = "wayland";
  };
}
