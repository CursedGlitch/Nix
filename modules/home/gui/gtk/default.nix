{ pkgs, ... }:

{
  # ==========================
  # IMPORT
  # ==========================
  imports = [
    ./thunar.nix
  ];

  # ==========================
  # PROGRAM
  # ==========================
  gtk = {
    enable = true;

    # Icon theme configuration
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    # GTK theme configuration
    theme = {
      name = "catppuccin-mocha-blue-standard";
      package = pkgs.catppuccin-gtk.override {
        accents = [ "blue" ];
        variant = "mocha";
      };
    };

    # Extra configuration 
    gtk3.extraConfig = {
      "gtk-application-prefer-dark-theme" = 1;
      "gtk-icon-theme-name" = "Papirus-Dark";
    };
    
    # Extra configuration 
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };

  # Configure low-level desktop 
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      icon-theme = "Papirus-Dark";
    };
  };
}
