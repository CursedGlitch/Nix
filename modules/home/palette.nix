# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █   █▀▀ ▀█▀ ▀█▀ █▀▀
# ▓▀  █▀▓ ▓░  ▓▀   ▓░  ▓░ ▓▀ 
# ▀   ▀ ▀ ▀▀▀ ▀▀▀  ▀   ▀  ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────

rec {
  # ── Base ──
  bg = "#1a1b26";
  bg_dark = "#16161e";
  bg_alt = "#1f2335";
  bg_highlight = "#292e42";
  fg = "#c0caf5";
  fg_dark = white;
  fg_muted = "#787c99";
  comment = "#565f89";
  selection = "#283457";
  selection_alt = "#33467c";
  search = "#3b4261";
  surface = "#242b3d";
  # ── ANSI ──
  black = "#15161e";
  red = "#f7768e";
  green = "#9ece6a";
  yellow = "#e0af68";
  blue = "#7aa2f7";
  magenta = "#bb9af7";
  cyan = "#7dcfff";
  white = "#a9b1d6";
  bright_black = "#414868";
  bright_white = fg;

  # ── Extra ──
  teal = "#73daca";
  orange = "#ff9e64";
  # ── Helpers ──
  bare = hex: builtins.substring 1 6 hex;
  rgb =
    hex:
    let
      byte = s: (builtins.fromTOML "v = 0x${s}").v;
    in
    "${toString (byte (builtins.substring 1 2 hex))}, ${
      toString (byte (builtins.substring 3 2 hex))
    }, ${toString (byte (builtins.substring 5 2 hex))}";
}
