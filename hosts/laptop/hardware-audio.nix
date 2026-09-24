{ config, pkgs, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀      █▀█ █ █ █▀▄ ▀█▀ █▀█
# █  ▓  ▓░ ▄▀▄      █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀       █▀▓ █ ▓ █ ▓  ▓░ █ ▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀      ▀ ▀ ▀▀▀ ▀▀  ▀▀▀ ▀▀▀
# ========================================================================================================
{
  # Configure compressed RAM swap (ZRAM)
  zramSwap = {
    enable = true;
    memoryPercent = 50;
    algorithm = "zstd";
  }; 

  # Power management
  services.power-profiles-daemon.enable = false;

  # TLP
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      PLATFORM_PROFILE_ON_AC = "performance";
    };
  };

  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
 
  # Audio
  # Disable PulseAudio
  services.pulseaudio.enable = false; 
  # Realtime Kit for low-latency audio scheduling  
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;   # Support 32-bit ALSA applications
    pulse.enable = true;        # PulseAudio emulation layer
    jack.enable = true;         # JACK audio server emulation
    
    # Low-latency Audio Settings
    extraConfig.pipewire = {
      "99-low-latency" = {
        "context.properties" = {
          "default.clock.rate" = 48000;
          "default.clock.quantum" = 32;
          "default.clock.min-quantum" = 32;
          "default.clock.max-quantum" = 512;
        };
      };
    };
  };
}
