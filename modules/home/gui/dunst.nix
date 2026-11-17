{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▄ █ █ █▀▄█ █▀▀ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      █ ▓ █ ▓ █  ▓ ▀▀▓  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀  ▀▀▀ ▀  ▀ ▀▀▀  ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  services.dunst = {
    enable = true;
    settings = {
      global = {
        monitor = 0;
        follow = "mouse";
        width = 340;
        height = "(0, 300)";
        offset = "15x35";
        origin = "top-right";
        transparency = 10;

        # ── Layout and Borders ──
        frame_width = 2;
        frame_color = "#414868";
        corner_radius = 12;
        gap_size = 4;
        separator_height = 1;
        padding = 14;
        horizontal_padding = 14;
        text_icon_padding = 14;

        # ── Fonts ──
        font = "Hack Nerd Font 10";
        line_height = 0;
        markup = "full";
        format = "<b>%s</b>\\n%b";
        alignment = "left";
        vertical_alignment = "center";

        # ── Behavior ──
        show_age_threshold = 60;
        word_wrap = true;
        ignore_newline = false;
        stack_duplicates = true;
        hide_duplicate_count = false;
        show_indicators = "no";
        icon_position = "left";
        max_icon_size = 48;
        icon_corner_radius = 8;
        icon_theme = "Tela-dark";
        enable_recursive_icon_lookup = true;
        sort = "yes";
        sticky_history = "yes";
        ellipsize = "middle";
        idle_threshold = 120;
        browser = "${pkgs.xdg-utils}/bin/xdg-open";
        notification_limit = 5;
        history_length = 20;
        ignore_dbusclose = true;

        # ── Fullscreen ──
        fullscreen = "delay";

        # ── Mouse ──
        mouse_left_click = "do_action";
        mouse_middle_click = "close_current";
        mouse_right_click = "close_all";
      };

      # ── Notifications ──
      # Low Urgency
      urgency_low = {
        background = "#1a1b26";
        foreground = "#a9b1d6";
        frame_color = "#1a1b26";
        timeout = 5;
      };
      # Normal Urgency
      urgency_normal = {
        background = "#1a1b26";
        foreground = "#c0caf5";
        frame_color = "#414868";
        timeout = 4;
      };
      # Critical Urgency
      urgency_critical = {
        background = "#1a1b26";
        foreground = "#f7768e";
        frame_color = "#f7768e";
        timeout = 0;
      };
    };
  };
}
