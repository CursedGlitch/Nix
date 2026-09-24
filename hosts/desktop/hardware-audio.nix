{ config, pkgs, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀      █▀█ █ █ █▀▄ ▀█▀ █▀█
# █  ▓  ▓░ ▄▀▄      █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀       █▀▓ █ ▓ █ ▓  ▓░ █ ▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀      ▀ ▀ ▀▀▀ ▀▀  ▀▀▀ ▀▀▀
# ========================================================================================================
{
  zramSwap = {
    enable = true;
    algorithm = "zstd";
  }; 
  services.power-profiles-daemon.enable = true;

  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
 
  # Audio
  services.pulseaudio.enable = false; 
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
    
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
