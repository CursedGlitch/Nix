{ config, inputs, osConfig, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  isLaptop = osConfig.networking.hostName == "crowy";
  palette = import ../../palette.nix;
in

{
  # ── Module ──
  imports = [ ./hyprlock.nix ];

  wayland.windowManager.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage = null;
    configType = "lua";

    # ── Config ──
    extraLuaFiles = {
      "conf.animations" = ./conf/animations.lua;
      "conf.apps" = ./conf/apps.lua;
      "conf.binds" = ./conf/binds.lua;
      "conf.envs" = ./conf/envs.lua;
      "conf.execs" = ./conf/execs.lua;
      "conf.general" = {
        content =
          builtins.replaceStrings
            [ "@bg@" "@blue@" "@magenta@" ]
            [
              (palette.bare palette.bg)
              (palette.bare palette.blue)
              (palette.bare palette.magenta)
            ]
            (builtins.readFile ./conf/general.lua);
      };
      "conf.input" = ./conf/input.lua;
      "conf.monitors" = if isLaptop then ./conf/monitors-laptop.lua else ./conf/monitors-desktop.lua;
      "conf.window-rules" = ./conf/window-rules.lua;

      "conf.vars" = {
        autoLoad = false;
        content = ''
          return {
            home = "${config.home.homeDirectory}",
            scripts = "${../../scripts}",
            is_laptop = ${builtins.toJSON isLaptop},
            kb_variant = ${builtins.toJSON osConfig.services.xserver.xkb.variant},
          }
        '';
      };
    };
  };

  # ── Hyprtoolkit (file picker) ──
  xdg.configFile."hypr/hyprtoolkit.conf" = {
    source = pkgs.replaceVars ./hyprtoolkit.conf {
      background = "0xFF${palette.bare palette.bg}";
      base = "0xFF${palette.bare palette.bg_alt}";
      text = "0xFF${palette.bare palette.fg}";
      alternate_base = "0xFF${palette.bare palette.bg_highlight}";
      bright_text = "0xFF${palette.bare palette.fg}";
      link_text = "0xFF${palette.bare palette.blue}";
      accent = "0xFF${palette.bare palette.blue}";
      accent_secondary = "0xFF${palette.bare palette.magenta}";
    };
    force = true;
  };
}
