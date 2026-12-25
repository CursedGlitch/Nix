{ lib, osConfig, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █   █ █▀█ ▓ ▓ █▀▓ █▀█ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    █ █ ▓ █▀▓ ▀█▀ ▓▀▄ █▀▓ ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀▀▀ ▀ ▀  ▀  ▀▀  ▀ ▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  isLaptop = osConfig.networking.hostName == "crowy";
  isDesktop = osConfig.networking.hostName == "crow";
  palette = import ../../palette.nix;
  base = builtins.fromJSON (builtins.readFile ./config-hyprland.jsonc);

  batteryColor =
    n:
    if n > 80 then
      palette.blue
    else if n > 60 then
      palette.magenta
    else if n > 40 then
      palette.yellow
    else if n > 20 then
      palette.orange
    else
      palette.red;

  batterySvg =
    color: n:
    let
      hex = builtins.substring 1 6 color;
      fillH = 28 * n / 100;
      fillY = 7 + 28 - fillH;
      fillRect =
        if n == 0 then
          ""
        else
          ''<rect x="7" y="${toString fillY}" width="30" height="${toString fillH}" fill="${color}" fill-opacity="0.45"/>'';
    in
    pkgs.writeText "waybar-battery-${hex}-${toString n}.svg" ''
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 44 40">
        <defs>
          <clipPath id="inner"><rect x="7" y="7" width="30" height="28" rx="8"/></clipPath>
        </defs>
        <g clip-path="url(#inner)">${fillRect}</g>
        <rect x="3" y="3" width="38" height="36" rx="11" fill="none" stroke="${color}" stroke-width="2"/>
        <rect x="18" y="0" width="8" height="5" rx="2" fill="${color}"/>
      </svg>
    '';

  batteryLevelCss = lib.concatStringsSep "\n" (
    lib.concatMap (
      n:
      let
        level = toString n;
        color = batteryColor n;
      in
      [
        ''#custom-battery.level-${level} { background-image: url("${batterySvg color n}"); color: ${color}; }''
        ''#custom-battery.charging-${level} { background-image: url("${batterySvg palette.green n}"); color: ${palette.green}; }''
      ]
    ) (lib.range 0 100)
  );

  volumeLevels = map (i: i * 5) (lib.range 0 20);

  volumeSvg =
    color: muted: n:
    let
      hex = builtins.substring 1 6 color;
      fillH = 9.6 * n / 100;
      fillY = 12.8 - fillH;
      fillRect =
        if n == 0 then
          ""
        else
          ''<rect x="1.5" y="${toString fillY}" width="8" height="${toString fillH}" fill="${color}" fill-opacity="0.45"/>'';
      right =
        if muted then
          ''<path d="M10.4 6.2 L13.8 9.8 M13.8 6.2 L10.4 9.8" fill="none" stroke="${color}" stroke-width="1.3" stroke-linecap="round"/>''
        else
          ''
            <path d="M10.3 6.2 Q11.7 8 10.3 9.8" fill="none" stroke="${color}" stroke-width="1.3" stroke-linecap="round"/>
            <path d="M12.3 4.6 Q14.2 8 12.3 11.4" fill="none" stroke="${color}" stroke-width="1.3" stroke-linecap="round"/>
          '';
    in
    pkgs.writeText "waybar-volume-${hex}-${if muted then "muted-" else ""}${toString n}.svg" ''
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16">
        <defs>
          <clipPath id="spk"><path d="M2 6 H4.8 L8.5 3.2 V12.8 L4.8 10 H2 Z"/></clipPath>
        </defs>
        <g clip-path="url(#spk)">${fillRect}</g>
        <path d="M2 6 H4.8 L8.5 3.2 V12.8 L4.8 10 H2 Z" fill="none" stroke="${color}" stroke-width="1.3" stroke-linejoin="round"/>
        ${right}
      </svg>
    '';

  volumeCss = lib.concatStringsSep "\n" (
    lib.concatMap (
      n:
      let
        level = toString n;
      in
      [
        ''#custom-volume.level-${level} { background-image: url("${volumeSvg palette.blue false n}"); }''
        ''#custom-volume.muted-${level} { background-image: url("${volumeSvg palette.red true n}"); }''
      ]
    ) volumeLevels
  );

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
  withPeripherals =
    list: if isDesktop then insertBefore "tray" "custom/battery-peripherals" list else list;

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

  withSeparators =
    list:
    if list == [ ] then
      [ ]
    else if builtins.length list == 1 then
      list
    else
      [
        (builtins.head list)
        "custom/separator"
      ]
      ++ withSeparators (builtins.tail list);

  connectivityModules = [
    "custom/performance"
    "custom/gamemode"
  ]
  ++ base."group/connectivity".modules;

  waybarConfigBase =
    base
    // {
      "custom/net-icon" = {
        exec = "${../../scripts}/net-icon.sh";
        interval = 3;
        return-type = "json";
        tooltip = true;
        align = 0.5;
        format = "{}";
        on-click = "kitty --class float-impala -e impala";
      };
      # ── Conectividad: rendimiento y gamemode ──
      "group/connectivity" = base."group/connectivity" // {
        modules = withSeparators connectivityModules;
      };
      "custom/separator" = {
        format = "│";
        tooltip = false;
      };
      backlight = {
        format = "{icon}";
        format-icons = [
          "󰃞"
          "󰃟"
          "󰃠"
        ];
        interval = 2;
        tooltip-format = "{percent}%";
        on-scroll-up = "brightnessctl set 5%+";
        on-scroll-down = "brightnessctl set 5%-";
      };
      "custom/volume" = {
        exec = "${../../scripts}/volume-status.sh";
        interval = 1;
        return-type = "json";
        tooltip = true;
        align = 0.5;
        format = "{}";
        on-scroll-up = "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+";
        on-scroll-down = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        on-click = "pavucontrol";
        on-click-right = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      };
      "custom/performance" = {
        exec = "${../../scripts}/performance-mode.sh status";
        interval = 2;
        return-type = "json";
        tooltip = true;
        align = 0.5;
        format = "{}";
        on-click = "${../../scripts}/performance-mode.sh toggle";
        on-click-right = "${../../scripts}/performance-mode.sh power-saver";
      };
      "custom/gamemode" = {
        exec = "${../../scripts}/gamemode.sh status";
        interval = 2;
        return-type = "json";
        tooltip = true;
        align = 0.5;
        format = "{}";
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
    // lib.optionalAttrs isDesktop {
      temperature = removeAttrs base.temperature [ "thermal-zone" ] // {
        "hwmon-path-abs" = "/sys/devices/pci0000:00/0000:00:18.3/hwmon";
        "input-filename" = "temp1_input";
      };
    }
    # ── Laptop ──
    // lib.optionalAttrs isLaptop {
      "custom/battery" = {
        exec = "${../../scripts}/battery-status.sh";
        interval = 5;
        return-type = "json";
        tooltip = true;
        format = "{}";
      };
      modules-right = withPeripherals (insertBefore "tray" "custom/battery" base.modules-right);
    }
    // lib.optionalAttrs isDesktop peripheralBattery;

  waybarConfig = waybarConfigBase // {
    cpu = withStatsSeparator waybarConfigBase.cpu;
    temperature = withStatsSeparator waybarConfigBase.temperature;
    memory = withStatsSeparator waybarConfigBase.memory;
  };
in
{
  programs.waybar = {
    enable = true;
    style = pkgs.replaceVars ./style.css {
      inherit (palette)
        bg
        fg
        blue
        green
        red
        magenta
        comment
        ;
      bgRgb = palette.rgb palette.bg;
      brightBlackRgb = palette.rgb palette.bright_black;
      batteryLevels = batteryLevelCss;
      volumeLevels = volumeCss;
    };
    systemd.enable = true;
    settings = [ waybarConfig ];
  };
}
