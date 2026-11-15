{ config, pkgs, ... }:
# ───────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀█ █▀█ █▀▀ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▓▀▄ █ ▓ ▓▀   ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀ ▀ ▀▀▀ ▀   ▀▀▀
# ───────────────────────────────────────────────────────────────────────────────
{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;

    theme = "rofi-style";

    settings = {
      font = "Hack Nerd Font 12";
      modes                = "drun,run,filebrowser,window";
      show-icons           = true;
      icon-theme           = "Tela-circle-black";
      "display-drun"       = "APPS";
      "display-run"        = "RUN";
      "display-filebrowser" = "FILES";
      "display-window"     = "WINDOW";
      "drun-display-format" = "{name}";
      "hover-select"       = true;
      "disable-history"    = true;
      "sort"               = true;
      "case-sensitive"     = false;
      "cycle"              = true;
      "kb-row-up"          = "Alt+k";
      "kb-row-down"        = "Alt+j";
      "kb-accept-entry"    = "Return,KP_Enter";
      "ml-row-down"        = "ScrollDown";
      "ml-row-up"          = "ScrollUp";
    };
  };

  xdg.dataFile."rofi/themes/rofi-style.rasi" = {
    source = pkgs.replaceVars ./rofi-style.rasi {
      home = config.home.homeDirectory;
    };
    force = true;
  };
}
