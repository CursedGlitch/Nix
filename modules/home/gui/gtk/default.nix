{ pkgs, ... }:

{
  gtk = {
    enable = true;

    # Icon theme configuration
    iconTheme = {
      name = "Tela-circle-black";
      package = pkgs.tela-circle-icon-theme.override { colorVariants = [ "black" ]; };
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
      "gtk-icon-theme-name" = "Tela-circle-black";
    };
    
    # Extra configuration 
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };

  # Configure low-level desktop 
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      icon-theme = "Tela-circle-black";
    };
  };
}
