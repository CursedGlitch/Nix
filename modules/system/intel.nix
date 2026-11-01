{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# ▀█▀ █▀▄█ ▀█▀ █▀▀ █  
#  ▓░ █  ▓  ▓░ ▓▀  ▓░ 
# ▀▀▀ ▀  ▀  ▀  ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Intel CPU microcode updates ──
  hardware.cpu.intel.updateMicrocode = true;

  # ── Hardware graphics and GPU acceleration ── 
  hardware.graphics = {
    enable = true;
    enable32Bit = true;

    # ── Driver packages ── 
    extraPackages = with pkgs; [
      intel-media-driver      # VA-API user-mode driver                   
      vpl-gpu-rt              # Intel Video Processing 
      libvulkan               # Vulkan support 
      vulkan-loader           # Vulkan ICD loader
      intel-compute-runtime   # OpenCL
    ];
  };
}
