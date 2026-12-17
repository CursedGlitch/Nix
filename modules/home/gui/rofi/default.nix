{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀█ █▀█ █▀▀ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓▀▄ █ ▓ ▓▀   ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀ ▀ ▀▀▀ ▀   ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in

{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;

    theme = "rofi-style";

    settings = {
      font = "Hack Nerd Font 12";
      modes = "drun,run";
      show-icons = true;
      icon-theme = "Tela-dark";
      "display-drun" = "";
      "display-run" = "";
      "drun-display-format" = "{name}";
      "hover-select" = true;
      "disable-history" = true;
      "sort" = true;
      "case-sensitive" = false;
      "cycle" = true;
      "kb-row-up" = "Up,Alt+k";
      "kb-row-down" = "Down,Alt+j";
      "kb-accept-entry" = "Return,KP_Enter";
      "ml-row-down" = "ScrollDown";
      "ml-row-up" = "ScrollUp";
    };
  };

  xdg.dataFile."rofi/themes/rofi-style.rasi" = {
    source = pkgs.replaceVars ./rofi-style.rasi {
      home = config.home.homeDirectory;
      inherit (palette)
        bg
        fg
        comment
        blue
        red
        bright_black
        surface
        selection_alt
        ;
    };
    force = true;
  };

  xdg.configFile."wallpaper/wallpaper-grid.rasi" = {
    source = pkgs.replaceVars ./wallpaper-grid.rasi {
      inherit (palette)
        bg
        fg
        comment
        blue
        selection_alt
        bright_black
        ;
    };
    force = true;
  };
}
