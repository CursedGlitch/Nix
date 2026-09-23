{ config, pkgs, ... }:
# ========================================================================================================
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▄ █ █ █▀▄█ █▀▀ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      █ ▓ █ ▓ █  ▓ ▀▀▓  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀  ▀▀▀ ▀  ▀ ▀▀▀  ▀ 
# ========================================================================================================
{
  services.dunst = {
    enable = true;
    settings = {
      global = {
        monitor = 0;
        follow = "mouse";
        width = 320;
        height = 300;
        offset = "15x35";
        origin = "top-right";
        transparency = 0;
        
        # Borders and overall design
        frame_width = 2;
        corner_radius = "12 12 12 12"; 
        gap_size = 0; 
        separator_height = 2;
        padding = 12;
        horizontal_padding = 12;
        text_icon_padding = 12;

        # Fonts 
        font = "Hack Nerd Font 10";
        line_height = 0;
        markup = "full";
        format = "<b>%s</b>\n%b"; 
        alignment = "left";
        vertical_alignment = "center";

        # Behavior 
        show_age_threshold = 60;
        word_wrap = true;
        ignore_newline = false;
        stack_duplicates = true;
        hide_duplicate_count = false;
        show_indicators = "no";
        icon_position = "left";
        max_icon_size = 40;
        sort = "yes";
        sticky_history = "yes";
        ellipsize = "middle";
        idle_threshold = 120;
        browser = "${pkgs.xdg-utils}/bin/xdg-open";
        notification_limit = 5;
        history_length = 20;
        force_rtl = "no";
        
        # Fullscreen 
        fullscreen = "delay"; 

        # Keyboard 
        close_ksym = "ctrl+N"; 

        # Mouse actions
        mouse_left_click = "do_action";
        mouse_middle_click = "close_current";
        mouse_right_click = "close_all";
      };

      # Low Urgency Notification
      urgency_low = {
        background = "#1a1b26";
        foreground = "#c0caf5";
        frame_color = "#414868";
        timeout = 5;
      };

      # Normal Urgency Notification
      urgency_normal = {
        background = "#1a1b26";
        foreground = "#c0caf5";
        frame_color = "#7aa2f7"; 
        timeout = 4;
      };

      # Critical Urgency Notification 
      urgency_critical = {
        background = "#1a1b26";
        foreground = "#f7768e";
        frame_color = "#f7768e"; 
        timeout = 0;
      };
    };
  };
}
