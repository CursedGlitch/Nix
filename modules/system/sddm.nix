{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────
# █▀▀ █▀▄ █▀▄ █▀█▀█
# ▀▀▓ █ ▓ █ ▓ █   ▓
# ▀▀▀ ▀▀  ▀▀  ▀   ▀
# ─────────────────────────────────────────────────────────────────────────
let
  palette = import ../home/palette.nix;

  colorsJs = pkgs.writeText "colors.js" ''
    .pragma library
    var bg = "${palette.bg}";
    var bg_dark = "${palette.bg_dark}";
    var bg_alt = "${palette.bg_alt}";
    var bg_highlight = "${palette.bg_highlight}";
    var fg = "${palette.fg}";
    var fg_muted = "${palette.fg_muted}";
    var comment = "${palette.comment}";
    var surface = "${palette.surface}";
    var red = "${palette.red}";
    var green = "${palette.green}";
    var yellow = "${palette.yellow}";
    var blue = "${palette.blue}";
    var magenta = "${palette.magenta}";
    var cyan = "${palette.cyan}";
    var orange = "${palette.orange}";

    function alpha(hex, a) {
        var v = Math.round(Math.max(0, Math.min(1, a)) * 255);
        var s = v.toString(16);
        if (s.length < 2) s = "0" + s;
        var c = "" + hex;
        return "#" + s + c.substring(c.indexOf("#") + 1);
    }
  '';

  cursed-sddm = pkgs.runCommand "cursed-sddm-theme" { } ''
    themeDir="$out/share/sddm/themes/cursed-sddm"
    mkdir -p "$themeDir"
    cp ${./sddm-theme/Main.qml} "$themeDir/Main.qml"
    cp ${./sddm-theme/metadata.desktop} "$themeDir/metadata.desktop"
    cp ${./sddm-theme/theme.conf} "$themeDir/theme.conf"
    cp ${./sddm-theme/background.png} "$themeDir/background.png"
    cp ${colorsJs} "$themeDir/colors.js"
  '';
in

{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "cursed-sddm";
    settings = {
      Theme = {
        CursorTheme = "catppuccin-mocha-dark-cursors";
        CursorSize = 30;
      };
      General.GreeterEnvironment = "XCURSOR_PATH=/run/current-system/sw/share/icons";
    };
  };

  environment.systemPackages = [
    cursed-sddm
    pkgs.catppuccin-cursors.mochaDark
  ];
  services.displayManager.defaultSession = "hyprland";
}
