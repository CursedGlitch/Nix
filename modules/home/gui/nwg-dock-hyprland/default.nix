{ ... }:
# ─────────────────────────────────────────────────────────────────────────────
# █▀▄ █▀█ █▀▀ █ █
# █ ▓ █ ▓ ▓░  ▓▀▄
# ▀▀  ▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────
{
  xdg.configFile."nwg-dock-hyprland/style.css" = {
    source = ./style.css;
    force = true;
  };

  xdg.configFile."nwg-dock-hyprland/launcher.svg" = {
    source = ./launcher.svg;
    force = true;
  };
}
