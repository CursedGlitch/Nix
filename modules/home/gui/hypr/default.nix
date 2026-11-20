{ config, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Module ──
  imports = [
    ./hyprlock.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";

    # ── Config ──
    extraLuaFiles = {
      "conf.animations" = ./conf/animations.lua;
      "conf.apps" = ./conf/apps.lua;
      "conf.binds" = ./conf/binds.lua;
      "conf.envs" = ./conf/envs.lua;
      "conf.execs" = ./conf/execs.lua;
      "conf.general" = ./conf/general.lua;
      "conf.input" = ./conf/input.lua;
      "conf.monitors" = ./conf/monitors.lua;
      "conf.window-rules" = ./conf/window-rules.lua;

      "conf.vars" = {
        autoLoad = false;
        content = ''
          return {
            home = "${config.home.homeDirectory}",
            scripts = "${../../scripts}",
          }
        '';
      };
    };
  };
}
