{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄      
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓       
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀       
# ──────────────────────────────────────────────────────────────────────────────────────────────────────── 
{
  wayland.windowManager.hyprland = {
    enable = true;
    settings = { };
    extraConfig = " ./conf/";
  };

  xdg.configFile = {
    "hypr/hyprland.lua".source = ./hyprland.lua;
    "hypr/conf".source = ./conf;
  };

  # ── Imports ──
  imports = [
    ./hyprlock.nix
  ];
}
