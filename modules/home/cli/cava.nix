{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ █▀█ █ █ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▓░  █▀▓ █ ▓ █▀▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀▀ ▀ ▀ ▀▀  ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.cava = {
    enable = true;
    settings = {
      general = {
        bars = 30;
        channels = "mono";
        framerate = 60;
        sens = 100;
      };

      # ── Audio Input ──
      input = {
        method = "pulse";
        source = "auto";
      };

      # ── Visualizer UI output para terminal ──
      output = {
        method = "ncurses";
      };

      # ── Frequency ──
      smoothing = {
        monstercat = 1;
        integral = 77;
        decay_speed = 1.6;
      };
    };
  };
}
