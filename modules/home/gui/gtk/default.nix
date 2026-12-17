{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ ▀█▀ █ █
# ▓░█  ▓░ ▓▀▄
# ▀▀▀  ▀  ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
let
  gtkTheme = {
    name = "Tokyonight-Dark";
    package = pkgs.tokyonight-gtk-theme;
  };
in

{
  gtk = {
    enable = true;
    colorScheme = "dark";
    # ── Icon theme configuration ──
    iconTheme = {
      name = "Tela-dark";
      package = pkgs.tela-icon-theme;
    };
    # ── GTK theme configuration ──
    theme = gtkTheme;
    gtk4.theme = gtkTheme;
  };

  # ── Cursor Config ──
  home.pointerCursor = {
    enable = true;
    name = "catppuccin-mocha-dark-cursors";
    package = pkgs.catppuccin-cursors.mochaDark;
    size = 30;
    gtk.enable = true;
    x11.enable = true;
  };

  # ── Configure low-level desktop ──
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      icon-theme = "Tela-dark";
      gtk-theme = "Tokyonight-Dark";
    };
  };

  # ── Modules ──
  imports = [
    ./thunar.nix
  ];
}
