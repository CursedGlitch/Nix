{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █ █ █▀█ █▀▀ ▀█▀ ▀█▀ ▓ ▓    █▀▀ █▀█ █   █▀█ █▀█ █▀▀
# ▓░█ █▀▓ █ ▓ ▀▀▓  ▓░  ▓░ ▀█▀    ▓░  █ ▓ ▓░  █ ▓ ▓▀▄ ▀▀▓
# ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀  ▀   ▀   ▀     ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in

{
  programs.ghostty.settings = {
    background = palette.bg;
    foreground = palette.fg;
    selection-background = palette.selection;
    selection-foreground = palette.fg;

    palette = [
      "0=${palette.black}"
      "1=${palette.red}"
      "2=${palette.green}"
      "3=${palette.yellow}"
      "4=${palette.blue}"
      "5=${palette.magenta}"
      "6=${palette.cyan}"
      "7=${palette.white}"
      "8=${palette.bright_black}"
      "9=${palette.red}"
      "10=${palette.green}"
      "11=${palette.yellow}"
      "12=${palette.blue}"
      "13=${palette.magenta}"
      "14=${palette.cyan}"
      "15=${palette.bright_white}"
    ];
  };
}
