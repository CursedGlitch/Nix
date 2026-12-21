{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █ █ █ █▀▀ █▀▄ █▀▀ █ █ █▀▀ █   █   █▀▄ █▀█ █▀▀ █ █
# █▀  █ █ █ █▄█ █ █ █▀  █▀█ █▄█ █   █   █ █ █ █ █▄█ █ █
# ▀   ▀▀▀ ▀ ▀ ▀ ▀▀  ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀  ▀▀▀ ▀ ▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in
{
  xdg.configFile."quickshell/dock/shell.qml" = {
    source = pkgs.replaceVars ./shell.qml {
      inherit (palette) fg blue magenta;
      iconTheme = config.gtk.iconTheme.name;
    };
    force = true;
  };

  xdg.configFile."quickshell/dock/launcher.svg" = {
    source = pkgs.replaceVars ./launcher.svg {
      inherit (palette) fg;
    };
    force = true;
  };
}
