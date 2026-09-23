{ config, pkgs, ... }:
# ========================================================================================================
# ▀█▀ █▀▄█ ▀█▀ █▀▀ █  
#  ▓░ █  ▓  ▓░ ▓▀  ▓░ 
# ▀▀▀ ▀  ▀  ▀  ▀▀▀ ▀▀▀
# ========================================================================================================
{
  # Intel CPU microcode updates 
  hardware.cpu.intel.updateMicrocode = true;

  # Hardware graphics and GPU acceleration 
  hardware.graphics = {
    enable = true;
    
    # Driver packages 
    extraPackages = with pkgs; [
      intel-media-driver # VA-API user-mode driver for Intel graphics
      vpl-gpu-rt         # Intel Video Processing 
      libvulkan          # Vulkan support 
      vulkan-loader      # Vulkan ICD loader
    ];
    
    # 32-bit graphics support 
    enable32Bit = true;
  };
}
