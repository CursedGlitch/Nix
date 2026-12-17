# ────────────────────────────────────────────────────────────────────────────────────────────────────
# ▀█▀ █ █ █▀▀ █▀█▀█ █▀▀    ▓ ▓ █▀█ ▀▀█ ▀█▀
#  ▓░ █▀▓ ▓▀  █   ▓ ▓▀     ▀█▀ █▀▓ ▓▀▀  ▓░
#  ▀  ▀ ▀ ▀▀▀ ▀   ▀ ▀▀▀     ▀  ▀ ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in

{
  # ── Manager UI ──
  mgr = {
    cwd = { fg = palette.blue; bold = true; };
    find_keyword = { fg = palette.yellow; bold = true; };
    find_position = { fg = palette.magenta; bold = true; };
    symlink_target = { fg = palette.cyan; italic = true; };
    marker_copied = { fg = palette.green; bg = palette.green; };
    marker_cut = { fg = palette.red; bg = palette.red; };
    marker_marked = { fg = palette.cyan; bg = palette.cyan; };
    marker_selected = { fg = palette.yellow; bg = palette.yellow; };
    count_copied = { fg = palette.bg; bg = palette.green; };
    count_cut = { fg = palette.bg; bg = palette.red; };
    count_selected = { fg = palette.bg; bg = palette.yellow; };
    border_symbol = "│";
    border_style = { fg = palette.search; };
  };

  # ── Tabs ──
  tabs = {
    active = { fg = palette.bg; bg = palette.blue; bold = true; };
    inactive = { fg = palette.blue; bg = palette.bg_alt; };
  };

  # ── Modes ──
  mode = {
    normal_main = { fg = palette.bg; bg = palette.blue; bold = true; };
    normal_alt = { fg = palette.blue; bg = palette.bg_alt; };
    select_main = { fg = palette.bg; bg = palette.magenta; bold = true; };
    select_alt = { fg = palette.magenta; bg = palette.bg_alt; };
    unset_main = { fg = palette.bg; bg = palette.red; bold = true; };
    unset_alt = { fg = palette.red; bg = palette.bg_alt; };
  };

  # ── Status bar ──
  status = {
    perm_sep = { fg = palette.comment; };
    perm_type = { fg = palette.green; };
    perm_read = { fg = palette.yellow; };
    perm_write = { fg = palette.red; };
    perm_exec = { fg = palette.cyan; };
    progress_label = { fg = palette.fg; bold = true; };
    progress_normal = { fg = palette.blue; bg = palette.search; };
    progress_error = { fg = palette.red; bg = palette.search; };
  };

  # ── Which-Key ──
  which = {
    border = { fg = palette.search; };
    cand = { fg = palette.cyan; };
    rest = { fg = palette.comment; };
    desc = { fg = palette.magenta; };
    separator_style = { fg = palette.search; };
  };

  # ── Confirmation ──
  confirm = {
    border = { fg = palette.search; };
    title = { fg = palette.blue; bold = true; };
    btn_yes = { fg = palette.bg; bg = palette.green; bold = true; };
    btn_no = { fg = palette.bg; bg = palette.red; bold = true; };
  };

  # ── Open with ──
  pick = {
    border = { fg = palette.search; };
    active = { fg = palette.bg; bg = palette.blue; };
    inactive = { fg = palette.fg; };
  };

  # ── Spot ──
  spot = {
    border = { fg = palette.search; };
    title = { fg = palette.blue; bold = true; };
    tbl_col = { fg = palette.magenta; };
    tbl_cell = { fg = palette.fg; };
  };

  # ── Filetype Colors ──
  filetype = {
    rules = [
      { mime = "image/*"; fg = palette.magenta; }
      { mime = "video/*"; fg = palette.orange; }
      { mime = "audio/*"; fg = palette.orange; }
      { mime = "application/zip"; fg = palette.yellow; }
      { mime = "application/{gzip,x-tar,x-xz,x-zstd,x-7z-compressed,x-rar}"; fg = palette.yellow; }
      { mime = "application/pdf"; fg = palette.red; }
      { url = "*.nix"; fg = palette.cyan; }
      { url = "*.md"; fg = palette.blue; }
    ];
  };
}
