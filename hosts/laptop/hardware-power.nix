{ ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀    █▀█ █▀█ █   █ █▀▀ █▀█
# █  ▓  ▓░ ▄▀▄    █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀     ▓▀  █ ▓ █ █ ▓ ▓▀  ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀    ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀    ▀   ▀▀▀ ▀▀▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Power Management ──
  services.tlp = {
    enable = true;
    settings = {
      # AC 
      CPU_SCALING_GOVERNOR_ON_AC = "powersave";
      CPU_ENERGY_PERF_POLICY_ON_AC = "balance_performance";
      # Battery 
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
      CPU_BOOST_ON_BAT = "0";
      CPU_HWP_DYN_BOOST_ON_BAT = "0";
      # PCIe, USB, Audio & WiFi 
      PCIE_ASPM_ON_BAT = "powersave";
      RUNTIME_PM_ON_BAT = "auto";
      USB_AUTOSUSPEND = "1";
      WIFI_PWR_ON_BAT = "on";
      SOUND_POWER_SAVE_ON_BAT = "1";
      SOUND_POWER_SAVE_CONTROLLER = "Y";
      NMI_WATCHDOG = "0";
    };
  };

  # ── Thermal ──
  services.thermald.enable = true;

  # ── Bat / Energy ──
  services.upower = {
    enable = true;
    criticalPowerAction = "PowerOff";
  };

  # ── Kernel Memory ──
  boot.kernel.sysctl."vm.swappiness" = 10;

  # ── Suspend ──
  boot.kernelParams = [ "mem_sleep_default=deep" ];
}
