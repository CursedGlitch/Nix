# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# ▀█▀ █ █ █▀▀ █▀█▀█ █▀▀    ▓ ▓ █▀█ ▀▀█ ▀█▀
#  ▓░ █▀▓ ▓▀  █   ▓ ▓▀     ▀█▀ █▀▓ ▓▀▀  ▓░
#  ▀  ▀ ▀ ▀▀▀ ▀   ▀ ▀▀▀     ▀  ▀ ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Manager UI ──
  mgr = {
    cwd = { fg = "#7aa2f7"; bold = true; };
    find_keyword = { fg = "#e0af68"; bold = true; };
    find_position = { fg = "#bb9af7"; bold = true; };
    symlink_target = { fg = "#7dcfff"; italic = true; };
    marker_copied = { fg = "#9ece6a"; bg = "#9ece6a"; };
    marker_cut = { fg = "#f7768e"; bg = "#f7768e"; };
    marker_marked = { fg = "#7dcfff"; bg = "#7dcfff"; };
    marker_selected = { fg = "#e0af68"; bg = "#e0af68"; };
    count_copied = { fg = "#1a1b26"; bg = "#9ece6a"; };
    count_cut = { fg = "#1a1b26"; bg = "#f7768e"; };
    count_selected = { fg = "#1a1b26"; bg = "#e0af68"; };
    border_symbol = "│";
    border_style = { fg = "#3b4261"; };
  };

  # ── Tabs ──
  tabs = {
    active = { fg = "#1a1b26"; bg = "#7aa2f7"; bold = true; };
    inactive = { fg = "#7aa2f7"; bg = "#1f2335"; };
  };

  # ── Modes ──
  mode = {
    normal_main = { fg = "#1a1b26"; bg = "#7aa2f7"; bold = true; };
    normal_alt = { fg = "#7aa2f7"; bg = "#1f2335"; };
    select_main = { fg = "#1a1b26"; bg = "#bb9af7"; bold = true; };
    select_alt = { fg = "#bb9af7"; bg = "#1f2335"; };
    unset_main = { fg = "#1a1b26"; bg = "#f7768e"; bold = true; };
    unset_alt = { fg = "#f7768e"; bg = "#1f2335"; };
  };

  # ── Status bar ──
  status = {
    perm_sep = { fg = "#565f89"; };
    perm_type = { fg = "#9ece6a"; };
    perm_read = { fg = "#e0af68"; };
    perm_write = { fg = "#f7768e"; };
    perm_exec = { fg = "#7dcfff"; };
    progress_label = { fg = "#c0caf5"; bold = true; };
    progress_normal = { fg = "#7aa2f7"; bg = "#3b4261"; };
    progress_error = { fg = "#f7768e"; bg = "#3b4261"; };
  };

  # ── Which-Key ──
  which = {
    border = { fg = "#3b4261"; };
    cand = { fg = "#7dcfff"; };
    rest = { fg = "#565f89"; };
    desc = { fg = "#bb9af7"; };
    separator_style = { fg = "#3b4261"; };
  };

  # ── Confirmation ──
  confirm = {
    border = { fg = "#3b4261"; };
    title = { fg = "#7aa2f7"; bold = true; };
    btn_yes = { fg = "#1a1b26"; bg = "#9ece6a"; bold = true; };
    btn_no = { fg = "#1a1b26"; bg = "#f7768e"; bold = true; };
  };

  # ── Open with ──
  pick = {
    border = { fg = "#3b4261"; };
    active = { fg = "#1a1b26"; bg = "#7aa2f7"; };
    inactive = { fg = "#c0caf5"; };
  };

  # ── Spot ──
  spot = {
    border = { fg = "#3b4261"; };
    title = { fg = "#7aa2f7"; bold = true; };
    tbl_col = { fg = "#bb9af7"; };
    tbl_cell = { fg = "#c0caf5"; };
  };

  # ── Filetype Colors ──
  filetype = {
    rules = [
      { mime = "image/*"; fg = "#bb9af7"; }
      { mime = "video/*"; fg = "#ff9e64"; }
      { mime = "audio/*"; fg = "#ff9e64"; }
      { mime = "application/zip"; fg = "#e0af68"; }
      { mime = "application/{gzip,x-tar,x-xz,x-zstd,x-7z-compressed,x-rar}"; fg = "#e0af68"; }
      { mime = "application/pdf"; fg = "#f7768e"; }
      { url = "*.nix"; fg = "#7dcfff"; }
      { url = "*.md"; fg = "#7aa2f7"; }
    ];
  };
}
