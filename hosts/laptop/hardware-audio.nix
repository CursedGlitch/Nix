{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀    █▀█ █ █ █▀▄ ▀█▀ █▀█
# █  ▓  ▓░ ▄▀▄    █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀     █▀▓ █ ▓ █ ▓  ▓░ █ ▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀    ▀ ▀ ▀▀▀ ▀▀  ▀▀▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{   
  # ── Audio ──
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  # ── PipeWire ──
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    # ── Low-latency Audio Settings ──
    extraConfig = {
      # Native PipeWire clients
      pipewire."99-low-latency" = {
        "context.properties" = {
          "default.clock.rate" = 48000;         # Set default audio sample rate to 48kHz
          "default.clock.quantum" = 256;        # Set default buffer size (quantum)
          "default.clock.min-quantum" = 64;     # Set minimum buffer size
          "default.clock.max-quantum" = 1024;   # Set maximum buffer size
        };
      };
      # PulseAudio clients
      pipewire-pulse."99-low-latency" = {
        "pulse.properties" = {
          "pulse.min.req" = "256/48000";
          "pulse.min.quantum" = "256/48000";
        };
      };
    };
  };

  # ── Multimedia Codecs ── 
  environment.systemPackages = with pkgs; [
    gst_all_1.gstreamer                         # Core GStreamer multimedia framework
    gst_all_1.gst-plugins-base                  # Essential GStreamer plugins
    gst_all_1.gst-plugins-good                  # GStreamer plugins under LGPL
    gst_all_1.gst-plugins-bad                   # Set of GStreamer plugins that need more quality/testing
    gst_all_1.gst-plugins-ugly                  # Set of GStreamer plugins with potential distribution issues
    gst_all_1.gst-libav                         # GStreamer plugin for Libav/FFmpeg integration
  ];
}
