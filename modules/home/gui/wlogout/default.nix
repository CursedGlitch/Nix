{ lib, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █   █ █   █▀█ █▀▀ █▀█ █ █ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    █ █ ▓ ▓░  █ ▓ ▓░█ █ ▓ █ ▓  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀  ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.wlogout = {
    enable = true;

    layout = [
      {
        label = "lock";
        action = "hyprlock";
        text = "";
        keybind = "l";
      }
      {
        label = "logout";
        action = "loginctl terminate-session $XDG_SESSION_ID";
        text = "";
        keybind = "e";
      }
      {
        label = "shutdown";
        action = "systemctl poweroff";
        text = "";
        keybind = "s";
      }
      {
        label = "reboot";
        action = "systemctl reboot";
        text = "";
        keybind = "r";
      }
      {
        label = "suspend";
        action = "hyprlock & sleep 1; systemctl suspend";
        text = "";
        keybind = "u";
      }
      {
        label = "hibernate";
        action = "systemctl hibernate";
        text = "";
        keybind = "h";
      }
    ];

    # ── Modules ──
    style = import ./style.nix {
      inherit lib;
      imgs = ./imgs;
    };
  };
}
