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
      modules-right = insertBefore "tray" "group/battery-mode" base.modules-right;
      "group/battery-mode" = {
        orientation = "horizontal";
        modules = [
          "custom/power-profile"
          "battery"
        ];
      };
      "custom/power-profile" = {
        exec = "$HOME/Nix/modules/home/scripts/power-profile.sh status";
        interval = 2;
        return-type = "json";
        tooltip = true;
        on-click = "$HOME/Nix/modules/home/scripts/power-profile.sh toggle";
        on-click-middle = "$HOME/Nix/modules/home/scripts/power-profile.sh balanced";
        on-scroll-up = "$HOME/Nix/modules/home/scripts/power-profile.sh performance";
        on-scroll-down = "$HOME/Nix/modules/home/scripts/power-profile.sh power-saver";
      };
      "custom/net-icon" = {
        exec = "$HOME/Nix/modules/home/scripts/net-icon.sh";
        interval = 3;
        return-type = "json";
        tooltip = false;
        on-click = "kitty --class float-impala -e impala";
      };
      network = {
        interval = 3;
        format-wifi = "{signalStrength}%";
        format-ethernet = "{ifname}";
        format-linked = "Sin IP";
        format-disconnected = "Desconectado";
        tooltip-format-wifi = "{essid}\n{signalStrength}% · {ipaddr}\n󰁅 {bandwidthDownBytes}  󰁆 {bandwidthUpBytes}";
        tooltip-format-ethernet = "{ifname} · {ipaddr}/{cidr}\n󰁅 {bandwidthDownBytes}  󰁆 {bandwidthUpBytes}";
        tooltip-format-disconnected = "Sin conexión";
        on-click = "kitty --class float-impala -e impala";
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
