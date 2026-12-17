{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▀ █ █
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █ ▓ ▓░  ▓▀▄
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in

{
  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        no_fade_in = false;
        grace = 0;
        disable_loading_bar = true;
      };

      # ── Background Image & Effects ──
      background = {
        monitor = "";
        path = "screenshot";
        blur_passes = 4;
        blur_size = 8;
        noise = 0.0116;
        contrast = 1.30;
        brightness = 0.80;
        vibrancy = 0.2100;
      };

      # ── Password Input Field ──
      input-field = {
        monitor = "";
        size = "280, 55";
        outline_thickness = 3;
        dots_size = 0.33;
        dots_spacing = 0.15;
        dots_center = true;
        fade_on_empty = false;
        font_color = "rgb(${palette.rgb palette.fg})";
        inner_color = "rgba(0, 0, 0, 0.0)";
        outer_color = "rgb(${palette.rgb palette.blue})";
        check_color = "rgb(${palette.rgb palette.yellow})";
        fail_color = "rgb(${palette.rgb palette.red})";
        fail_text = "<i>($ATTEMPTS)</i>";
        capslock_color = "rgb(${palette.rgb palette.yellow})";
        placeholder_text = "<i></i>";
        position = "0, -20";
        halign = "center";
        valign = "center";
      };

      # ── Text Labels ──
      label = [

        # Time
        {
          monitor = "";
          text = "cmd[update:1000] echo \"$(date +'%I:%M %p')\"";
          color = "rgb(${palette.rgb palette.fg})";
          font_size = 120;
          font_family = "Hack Nerd Font";
          position = "0, 160";
          halign = "center";
          valign = "center";
        }
        #Date
        {
          monitor = "";
          text = "cmd[update:1000] echo \"$(date +'%A, %d de %B')\"";
          color = "rgb(${palette.rgb palette.bright_black})";
          font_size = 24;
          font_family = "Hack Nerd Font";
          position = "0, 70";
          halign = "center";
          valign = "center";
        }
        # Spotify Current Song Title
        {
          monitor = "";
          text = "cmd[update:1000] echo \"$(playerctl --player=spotify metadata title 2>/dev/null || echo '')\"";
          color = "rgb(${palette.rgb palette.blue})";
          font_size = 14;
          font_family = "Hack Nerd Font";
          position = "0, -265";
          halign = "center";
          valign = "center";
        }
        # Spotify Current Artist
        {
          monitor = "";
          text = "cmd[update:1000] echo \"$(playerctl --player=spotify metadata artist 2>/dev/null)\"";
          color = "rgb(${palette.rgb palette.fg})";
          font_size = 12;
          font_family = "Hack Nerd Font";
          position = "0, -290";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };
}
