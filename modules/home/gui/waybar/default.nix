{ lib, osConfig, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █   █ █▀█ ▓ ▓ █▀▓ █▀█ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    █ █ ▓ █▀▓ ▀█▀ ▓▀▄ █▀▓ ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀▀▀ ▀ ▀  ▀  ▀▀  ▀ ▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  isLaptop = osConfig.networking.hostName == "crowy";
  palette = import ../../palette.nix;
  base = builtins.fromJSON (builtins.readFile ./config-hyprland.jsonc);

  insertBefore =
    marker: item: list:
    if list == [ ] then
      [ item ]
    else if builtins.head list == marker then
      [ item ] ++ list
    else
      [ (builtins.head list) ] ++ insertBefore marker item (builtins.tail list);

  peripheralBattery = {
    "custom/battery-peripherals" = {
      exec = "${../../scripts}/peripheral-battery.sh";
      interval = 10;
      return-type = "json";
      tooltip = true;
      "hide-empty-text" = true;
    };
  };
  withPeripherals = list: insertBefore "tray" "custom/battery-peripherals" list;

  waybarConfig =
    base
    // {
      "custom/net-icon" = {
        exec = "${../../scripts}/net-icon.sh";
        interval = 3;
        return-type = "json";
        tooltip = false;
        on-click = "kitty --class float-impala -e impala";
      };
      # ── Cava ──
      "custom/cava" = base."custom/cava" // {
        exec = "CAVA_CONFIG=${./cava.config} ${../../scripts}/cava.sh";
      };
      # ── Battery ──
      modules-right = withPeripherals base.modules-right;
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
    }
    # ── Desktop ──
    // lib.optionalAttrs (osConfig.networking.hostName == "crow") {
      temperature = removeAttrs base.temperature [ "thermal-zone" ] // {
        "hwmon-path-abs" = "/sys/devices/pci0000:00/0000:00:18.3/hwmon";
        "input-filename" = "temp1_input";
      };
    }
    # ── Laptop ──
    // lib.optionalAttrs isLaptop {
      "custom/power-profile" = {
        exec = "${../../scripts}/power-profile.sh status";
        interval = 2;
        return-type = "json";
        tooltip = true;
        on-click = "${../../scripts}/power-profile.sh toggle";
        on-click-middle = "${../../scripts}/power-profile.sh balanced";
        on-scroll-up = "${../../scripts}/power-profile.sh performance";
        on-scroll-down = "${../../scripts}/power-profile.sh power-saver";
      };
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
      modules-right = withPeripherals (insertBefore "tray" "group/battery-mode" base.modules-right);
      "group/battery-mode" = {
        orientation = "horizontal";
        modules = [ "custom/power-profile" "battery" ];
      };
    }
    // peripheralBattery;
in
{
  programs.waybar = {
    enable = true;
    style = "${pkgs.replaceVars ./style.css {
      inherit (palette) bg fg blue green yellow red comment;
      bgRgb = palette.rgb palette.bg;
      brightBlackRgb = palette.rgb palette.bright_black;
    }}";
    systemd.enable = true;
    settings = [ waybarConfig ];
  };
}
