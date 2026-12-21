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
      exec = "PERIPHERAL_BLUE='${palette.blue}' PERIPHERAL_GREEN='${palette.green}' PERIPHERAL_YELLOW='${palette.yellow}' PERIPHERAL_ORANGE='${palette.orange}' PERIPHERAL_RED='${palette.red}' PERIPHERAL_GRAY='${palette.comment}' ${../../scripts}/peripheral-battery.sh";
      interval = 10;
      return-type = "json";
      tooltip = true;
      "hide-empty-text" = true;
    };
  };
  withPeripherals = list: insertBefore "tray" "custom/battery-peripherals" list;

  graySeparator = " <span foreground='${palette.comment}'>│</span> ";
  withStatsSeparator =
    module:
    module
    // {
      format = "${module.format}${graySeparator}";
    }
    // lib.optionalAttrs (module ? "format-critical") {
      "format-critical" = "${module."format-critical"}${graySeparator}";
    };

  waybarConfigBase =
    base
    // {
      "custom/net-icon" = {
        exec = "${../../scripts}/net-icon.sh";
        interval = 3;
        return-type = "json";
        tooltip = true;
        format = "{}${graySeparator}";
        on-click = "kitty --class float-impala -e impala";
      };
      pulseaudio = base.pulseaudio // {
        format = "${base.pulseaudio.format}${graySeparator}";
        "format-muted" = "${base.pulseaudio."format-muted"}${graySeparator}";
      };
      # ── Conectividad: rendimiento y gamemode ──
      "group/connectivity" = base."group/connectivity" // {
        modules = [
          "custom/performance"
          "custom/gamemode"
        ]
        ++ base."group/connectivity".modules;
      };
      "custom/performance" = {
        exec = "${../../scripts}/performance-mode.sh status";
        interval = 2;
        return-type = "json";
        tooltip = true;
        format = "{}${graySeparator}";
        on-click = "${../../scripts}/performance-mode.sh toggle";
        on-click-right = "${../../scripts}/performance-mode.sh power-saver";
      };
      "custom/gamemode" = {
        exec = "${../../scripts}/gamemode.sh status";
        interval = 2;
        return-type = "json";
        tooltip = true;
        format = "{}${graySeparator}";
        on-click = "${../../scripts}/gamemode.sh toggle";
      };
      # ── Clima ──
      "custom/weather" = {
        exec = "${../../scripts}/weather.sh";
        interval = 600;
        return-type = "json";
        tooltip = true;
      };
      # ── Cava ──
      "custom/cava" = base."custom/cava" // {
        exec = "CAVA_CONFIG=${./cava.config} ${../../scripts}/cava.sh";
      };
      # ── Battery ──
      modules-right = withPeripherals base.modules-right;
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
        modules = [
          "custom/power-profile"
          "battery"
        ];
      };
    }
    // peripheralBattery;

  waybarConfig = waybarConfigBase // {
    cpu = withStatsSeparator waybarConfigBase.cpu;
    temperature = withStatsSeparator waybarConfigBase.temperature;
    memory = withStatsSeparator waybarConfigBase.memory;
  };
in
{
  programs.waybar = {
    enable = true;
    style = "${pkgs.replaceVars ./style.css {
      inherit (palette)
        bg
        fg
        blue
        green
        yellow
        red
        magenta
        comment
        ;
      bgRgb = palette.rgb palette.bg;
      brightBlackRgb = palette.rgb palette.bright_black;
    }}";
    systemd.enable = true;
    settings = [ waybarConfig ];
  };
}
