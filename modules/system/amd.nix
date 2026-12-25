{ ... }:
# ─────────────────────────────────────────────────────────────────────────
# █▀█ █▀█▀█ █▀▄
# █▀▓ █   ▓ █ ▓
# ▀ ▀ ▀   ▀ ▀▀
# ─────────────────────────────────────────────────────────────────────────
{
  # ── Firmware ──
  hardware.enableRedistributableFirmware = true;
  # ── AMD CPU microcode updates ──
  hardware.cpu.amd.updateMicrocode = true;
  # ── Hardware graphics and GPU acceleration ──
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
