{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    package = pkgs.kitty;

    font = {
      name = "Hack Nerd Font";
      size = 14.0;
    };

    settings = {
      # Visual & Layout Settings
      background_opacity = "0.85";
      dynamic_background_opacity = true;
      window_padding_width = 12;
      hide_window_decorations = "yes";

      text_composition_strategy = "1.0 0";
      remember_window_size = "no";
      initial_window_width = 1100;
      initial_window_height = 650;

      # Tab Bar 
      tab_bar_style = "powerline";
      tab_powerline_style = "slanted";
      tab_title_template = "{index}: {title}";

      # Scrollback Buffer & Mouse
      scrollback_lines = 10000;
      wheel_scroll_multiplier = 5.0;

      # UX Tweaks
      enable_audio_bell = false;
      confirm_os_window_close = 0;
      shell_integration = "enabled";
      url_style = "curly";

      # Palette
      background = "#1a1b26";
      foreground = "#c0caf5";
      selection_background = "#283457";
      selection_foreground = "#c0caf5";
      url_color = "#73daca";
      cursor = "#c0caf5";
      cursor_text_color = "#1a1b26";
      
      # Tab Bar 
      active_tab_background = "#7aa2f7";
      active_tab_foreground = "#1f2335";
      inactive_tab_background = "#16161e";
      inactive_tab_foreground = "#787c99";

      # Standard and bright ANSI colors
      color0 = "#15161e";
      color1 = "#f7768e";
      color2 = "#9ece6a";
      color3 = "#e0af68";
      color4 = "#7aa2f7";
      color5 = "#bb9af7";
      color6 = "#7dcfff";
      color7 = "#a9b1d6";

      color8 = "#414868";
      color9 = "#f7768e";
      color10 = "#9ece6a";
      color11 = "#e0af68";
      color12 = "#7aa2f7";
      color13 = "#bb9af7";
      color14 = "#7dcfff";
      color15 = "#c0caf5";
    };

    # Custom keybindings & Layouts
    extraConfig = ''
      map ctrl+c copy_or_interrupt
      map ctrl+v paste_from_clipboard
      map ctrl+t new_tab_with_cwd
      map ctrl+w close_tab
      map ctrl+tab next_tab
      map ctrl+shift+tab previous_tab
      map ctrl+shift+h show_scrollback
      map ctrl+equal change_font_size all +2.0
      map ctrl+minus change_font_size all -2.0
      map ctrl+0 change_font_size all 14.0
      
      # Window Splits
      map ctrl+\ launch --location=vsplit --cwd=current
      map ctrl+shift+\ launch --location=hsplit --cwd=current
      map ctrl+shift+x close_window
      map ctrl+shift+l next_layout
      map ctrl+up neighboring_window up
      map ctrl+down neighboring_window down
      map ctrl+left neighboring_window left
      map ctrl+right neighboring_window right
    '';
  };
}
