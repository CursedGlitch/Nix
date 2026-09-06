{ config, pkgs, ... }:

{
  programs.zathura = {
    enable = true;
    
    mappings = {
      # Recolor toggle
      "r" = "toggle recolor";

      # Navigation tweaks
      "J" = "scroll half-down";
      "K" = "scroll half-up";
      "gg" = "goto top";
      "G" = "goto bottom";

      # Quick Zoom controls
      "zi" = "zoom in";
      "zo" = "zoom out";
      "zz" = "adjust-window best-fit";

      # Toggle dual-page view on the fly
      "D" = "set pages-per-row 2";
      "S" = "set pages-per-row 1";
    };

    options = {
      # View & Rendering Settings
      adjust-open = "best-fit";
      font = "Hack Nerd Font 10";
      selection-clipboard = "clipboard";
      render-loading = true;
      smooth-scroll = true;

      # Scrolling & Zoom 
      scroll-step = 40;
      zoom-step = 10;

      # Dual Page View Settings
      pages-per-row = 2;          
      first-page-column = "1:1";  

      # UI Spacing
      page-padding = 10;
      statusbar-h-padding = 10;
      statusbar-v-padding = 5;

      # Recolor Settings 
      recolor = true;
      recolor-keephue = true;
      recolor-lightcolor = "#1a1b26"; 
      recolor-darkcolor = "#7aa2f7";  

      # Interface Palette 
      default-bg = "#1a1b26"; 
      default-fg = "#c0caf5";
      
      statusbar-bg = "#16161e";
      statusbar-fg = "#7aa2f7";
      
      inputbar-bg = "#16161e";
      inputbar-fg = "#c0caf5";
      
      notification-error-bg = "#f7768e";
      notification-error-fg = "#1a1b26";
      
      notification-warning-bg = "#e0af68";
      notification-warning-fg = "#1a1b26";
      
      highlight-color = "#e0af68";
      highlight-active-color = "#7dcfff";
      
      completion-bg = "#16161e";
      completion-fg = "#c0caf5";
      completion-highlight-bg = "#3b4261";
      completion-highlight-fg = "#7dcfff";
    };
  };
}
