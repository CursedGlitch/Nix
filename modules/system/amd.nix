{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀▄█ █▀▄
# █▀█ █  ▓ █ ▓
# ▀ ▀ ▀  ▀ ▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Firmware ──
  hardware.enableRedistributableFirmware = true;
  # ── AMD CPU microcode updates ──
  hardware.cpu.amd.updateMicrocode = true;
  # ── Hardware graphics and GPU acceleration ──
  # VA-API/Vulkan los aporta mesa (radeonsi/radv);
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
