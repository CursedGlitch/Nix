{ config, pkgs, ... }:
# ==========================
# HARDWARE & AUDIO
# ==========================
{
  # Configure compressed RAM swap (ZRAM)
  zramSwap = {
    enable = true;
    algorithm = "zstd";
  }; 

  # Power management
  services.power-profiles-daemon.enable = true;
  # Bluetooth hardware support
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  # Disable PulseAudio
  services.pulseaudio.enable = false;
  # Realtime Kit for low-latency audio scheduling 
  security.rtkit.enable = true;

  # PipeWire multimedia server configuration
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
