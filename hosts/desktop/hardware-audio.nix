{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀    █▀█ █ █ █▀▄ ▀█▀ █▀█
# █  ▓  ▓░ ▄▀▄    █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀     █▀▓ █ ▓ █ ▓  ▓░ █ ▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀    ▀ ▀ ▀▀▀ ▀▀  ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Audio ──
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  security.pam.loginLimits = [
    {
      domain = "@audio";
      item = "rtprio";
      type = "-";
      value = "95";
    }
    {
      domain = "@audio";
      item = "memlock";
      type = "-";
      value = "unlimited";
    }
  ];

  boot.extraModprobeConfig = ''
    options snd_hda_intel power_save=0 power_save_controller=N
  '';

  # ── PipeWire ──
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # Low-latency Audio Settings 
    extraConfig = {
      pipewire."99-low-latency" = {
        "context.properties" = {
          "default.clock.rate" = 48000;         # Default audio sample rate to 48kHz
          "default.clock.allowed-rates" = [
            44100
            48000
            96000
            176400
            192000
          ];
          "default.clock.quantum" = 256;        # Default buffer size (quantum)
          "default.clock.min-quantum" = 64;     # Minimum buffer size
          "default.clock.max-quantum" = 1024;   # Maximum buffer size
        };
      };
      # PulseAudio clients
      pipewire-pulse."99-low-latency" = {
        "pulse.properties" = {
          "pulse.min.req" = "256/48000";
          "pulse.min.quantum" = "256/48000";
        };
      };
      # Resampling 
      pipewire."99-resample" = {
        "stream.properties" = {
          "resample.quality" = 10;
        };
      };
      pipewire-pulse."99-resample" = {
        "stream.properties" = {
          "resample.quality" = 10;
        };
      };
      # Jack
      jack."99-jack" = {
        "jack.properties" = {
          "jack.show-midi" = true;
          "jack.global-buffer-size" = true;
        };
      };
    };

    # ── ALC1220 ──
    wireplumber.extraConfig."51-alsa-quality" = {
      "monitor.alsa.properties" = {
        "api.acp.auto-profile" = true;
        "api.acp.auto-port" = true;
      };
      "monitor.alsa.rules" = [
        {
          matches = [
            { "node.name" = "alsa_output.pci-0000_0c_00.4.analog-stereo"; }
          ];
          actions.update-props = {
            "audio.format" = "S32_LE";
            "audio.rate" = 192000;
          };
        }
      ];
    };
  };

  # ── Multimedia Codecs ──
  environment.systemPackages = with pkgs; [
    pipewire.jack                               # Wrapper pw-jack
    gst_all_1.gstreamer                         # Core Multimedia framework
    gst_all_1.gst-plugins-base                  # Essential plugins
    gst_all_1.gst-plugins-good                  # GStreamer Under LGPL
    gst_all_1.gst-plugins-bad                   # GStreamer plugins quality/testing
    gst_all_1.gst-plugins-ugly                  # GStreamer plugins potential distribution issues
    gst_all_1.gst-libav                         # GStreamer plugin for Libav/FFmpeg integration
  ];
}
