# ========================================================================================================
# █▀▀ ▀█▀ █ █
# ▓░█  ▓░ ▓▀▄
# ▀▀▀  ▀  ▀ ▀
# ========================================================================================================
{ pkgs, ... }: {
  gtk = {
    enable = true;                                   

    # Icon theme configuration
    iconTheme = {
      name = "Papirus-Dark"; # Set Papirus-Dark icon theme
      package = pkgs.papirus-icon-theme; # Specify package for Papirus icons
    };

    # GTK theme configuration
    theme = {
      name = "catppuccin-mocha-blue-standard"; # Set Catppuccin Mocha Blue GTK theme
      package = pkgs.catppuccin-gtk.override {
        accents = [ "blue" ]; # Use blue accent variant
        variant = "mocha"; # Use mocha color variant
      };
    };

    # Extra configuration 
    gtk3.extraConfig = {
      "gtk-application-prefer-dark-theme" = 1; # Force dark theme preference for GTK3 applications
      "gtk-icon-theme-name" = "Papirus-Dark"; # Enforce Papirus-Dark icon theme in GTK3
    };
    
    # Extra configuration 
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1; # Force dark theme preference for GTK4          
  };

  # Configure low-level desktop 
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark"; # Set system-wide preferred color scheme via dconf
      icon-theme = "Papirus-Dark"; # Set system-wide icon theme via dconf
    };
  };

  # ==========================
  # IMPORT
  # ==========================
  imports = [
    ./thunar.nix 
  ];
}
