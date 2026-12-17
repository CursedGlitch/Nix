{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ ▀█▀ ▀█▀ ▀█▀ ▓ ▓    █▀▀ █▀█ █   █▀█ █▀█ █▀▀
# ▓▀▄  ▓░  ▓░  ▓░ ▀█▀    ▓░  █ ▓ ▓░  █ ▓ ▓▀▄ ▀▀▓
# ▀ ▀ ▀▀▀  ▀   ▀   ▀     ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in

{
  programs.kitty.settings = {

    # ── Palette ──
    background = palette.bg;
    foreground = palette.fg;
    selection_background = palette.selection;
    selection_foreground = palette.fg;
    url_color = palette.teal;
    cursor = palette.fg;
    cursor_text_color = palette.bg;
    # ── Tab Bar ──
    active_tab_background = palette.blue;
    active_tab_foreground = palette.bg_alt;
    inactive_tab_background = palette.bg_dark;
    inactive_tab_foreground = palette.fg_muted;
    # ── Standard and bright ANSI colors ──
    color0 = palette.black;
    color1 = palette.red;
    color2 = palette.green;
    color3 = palette.yellow;
    color4 = palette.blue;
    color5 = palette.magenta;
    color6 = palette.cyan;
    color7 = palette.white;

    color8 = palette.bright_black;
    color9 = palette.red;
    color10 = palette.green;
    color11 = palette.yellow;
    color12 = palette.blue;
    color13 = palette.magenta;
    color14 = palette.cyan;
    color15 = palette.bright_white;
  };
}
