{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄ █▀█ █▀▀ █ █
# █ ▓ █ ▓ ▓░  ▓▀▄
# ▀▀  ▀▀▀ ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in

{
  xdg.configFile."nwg-dock-hyprland/style.css" = {
    source = pkgs.replaceVars ./style.css {
      inherit (palette) blue;
    };
    force = true;
  };

  xdg.configFile."nwg-dock-hyprland/launcher.svg" = {
    source = pkgs.replaceVars ./launcher.svg {
      inherit (palette) fg;
    };
    force = true;
  };
}
