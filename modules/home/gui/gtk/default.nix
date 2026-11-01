{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ ▀█▀ █ █
# ▓░█  ▓░ ▓▀▄
# ▀▀▀  ▀  ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  gtk = {
    enable = true; 

    # ── Icon theme configuration ──
    iconTheme = {
      name = "Papirus-Dark";               
      package = pkgs.papirus-icon-theme;   
    };
    # ── GTK theme configuration ──
    theme = {
      name = "catppuccin-mocha-blue-standard";  
      package = pkgs.catppuccin-gtk.override {
        accents = [ "blue" ];                    
        variant = "mocha";                       
      };
    };

    # ── Extra configuration ──
    gtk3.extraConfig = {
      "gtk-application-prefer-dark-theme" = 1;   
      "gtk-icon-theme-name" = "Papirus-Dark";    
      "gtk-theme-name" = "catppuccin-mocha-blue-standard";
    };
    gtk4.extraConfig = {
      "gtk-application-prefer-dark-theme" = 1;  
      "gtk-theme-name" = "catppuccin-mocha-blue-standard"; 
    };
  };

  # ── Cursor Config ──
  home.pointerCursor = {
    name = "Catppuccin-Mocha-Dark";
    package = pkgs.catppuccin-cursors.mochaDark;
    size = 28;
    gtk.enable = true;
    x11.enable = true;
    enable = true;
  };

  # ── Configure low-level desktop ── 
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";   
      icon-theme = "Papirus-Dark";    
      gtk-theme = "catppuccin-mocha-blue-standard";
    };
  };

  # ── Imports ──
  imports = [
    ./thunar.nix 
  ];
}
