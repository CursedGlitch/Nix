{ pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    font = "Hack Nerd Font 12";
    
    extraConfig = {
      # Available Modes 
      modi = "drun,run,filebrowser,window";
      show-icons = true;
      icon-theme = "Papirus";
      
      # Display Names 
      display-drun = "APPS";
      display-run = "RUN";
      display-filebrowser = "FILES";
      display-window = "WINDOW";
      
      drun-display-format = "{name}";
      hover-select = true;
      sort = true;
      case-sensitive = false;
      cycle = true;
      
      # Custom keyboard shortcuts for navigation
      kb-row-up = "Alt+k";
      kb-row-down = "Alt+j";
      kb-accept-entry = "Return,KP_Enter";
      
      # Mouse Ccrolling 
      ml-row-down = "ScrollDown";
      ml-row-up = "ScrollUp";
    };

    # Theme File 
    theme = ./rofi-style.rasi;
  };
}
