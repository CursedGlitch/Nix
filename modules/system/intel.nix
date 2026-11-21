{ config, lib, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# ▀█▀ █▀▄█ ▀█▀ █▀▀ █  
#  ▓░ █  ▓  ▓░ ▓▀  ▓░ 
# ▀▀▀ ▀  ▀  ▀  ▀▀▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Firmware ──
  hardware.enableRedistributableFirmware = true;

  # ── Intel CPU microcode updates ──
  hardware.cpu.intel.updateMicrocode = true;

  # ── Hardware graphics and GPU acceleration ── 
  hardware.graphics = {
    enable = true;
    enable32Bit = true;

    # ── Driver packages ── 
    extraPackages = with pkgs; [
      intel-media-driver        # VA-API user-mode driver
      vpl-gpu-rt                # Intel Video Processing
      vulkan-loader             # Vulkan ICD loader
      intel-compute-runtime     # OpenCL
    ];
    # 32-bit VA-API   
    extraPackages32 = with pkgs.pkgsi686Linux; [
      intel-media-driver
    ];
  };

  # ── Modern Intel VA-API driver ──
  environment.sessionVariables.LIBVA_DRIVER_NAME = lib.mkDefault "iHD";
}
