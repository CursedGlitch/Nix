{ lib, osConfig, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █   █ █▀█ ▓ ▓ █▀▓ █▀█ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    █ █ ▓ █▀▓ ▀█▀ ▓▀▄ █▀▓ ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀▀▀ ▀ ▀  ▀  ▀▀  ▀ ▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
let
  isLaptop = osConfig.networking.hostName == "crowy";
  base = builtins.fromJSON (builtins.readFile ./config-hyprland.jsonc);

  insertBefore =
    marker: item: list:
    if list == [ ] then
      [ item ]
    else if builtins.head list == marker then
      [ item ] ++ list
    else
      [ (builtins.head list) ] ++ insertBefore marker item (builtins.tail list);

  waybarConfig =
    base
    // lib.optionalAttrs isLaptop {
      modules-right = insertBefore "tray" "battery" base.modules-right;
      battery = {
        interval = 10;
        states = {
          warning = 30;
          critical = 15;
        };
        format = "{icon} {capacity}%";
        format-charging = "󰂄 {capacity}%";
        format-plugged = "󰂄 {capacity}%";
        format-icons = [
          "󰁺"
          "󰁻"
          "󰁼"
          "󰁽"
          "󰁾"
          "󰁿"
          "󰂀"
          "󰂁"
          "󰂂"
          "󰁹"
        ];
        tooltip-format = "{capacity}% • {timeTo}";
      };
    };
in
{
  programs.waybar = {
    enable = true;
    style = ./style.css;
    systemd.enable = true;
    settings = [ waybarConfig ];
  };
}
