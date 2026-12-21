{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █░█ █▄█ █▀█ █▀█ █▀▀ █▀▄▀█
# █▀█ ░█░ █▀▀ █▀▄ █▀░ █░▀░█
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in
{
  xdg.configFile."hyprfm/themes/tokyo-night.toml" = {
    source = pkgs.replaceVars ./tokyo-night.toml {
      inherit (palette)
        bg
        bg_dark
        black
        bg_highlight
        bright_black
        fg
        white
        fg_muted
        blue
        green
        yellow
        red
        magenta
        cyan
        ;
    };
    force = true;
  };
}
