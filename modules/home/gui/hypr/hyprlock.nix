{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▀ █ █
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █ ▓ ▓░  ▓▀▄
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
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
        path = "/home/crow/Pictures/Wallpapers/465688.jpg";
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
        font_color = "rgb(192, 202, 245)";
        inner_color = "rgba(0, 0, 0, 0.0)";
        outer_color = "rgb(122, 162, 247)";
        check_color = "rgb(224, 175, 104)";
        fail_color = "rgb(247, 118, 142)";
        fail_text = "<i>($ATTEMPTS)</i>";
        capslock_color = "rgb(224, 175, 104)";
        placeholder_text = "<i></i>";
        position = "0, -20";
        halign = "center";
        valign = "center";
      };

      # ── Text Labels (Music) ──
      label = [

        # Time
        {
          monitor = "";
          text = "cmd[update:1000] echo \"$(date +'%I:%M %p')\"";
          color = "rgb(192, 202, 245)";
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
          color = "rgb(65, 72, 104)";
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
          color = "rgb(122, 162, 247)";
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
          color = "rgb(192, 202, 245)";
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
