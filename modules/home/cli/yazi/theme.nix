# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# ▀█▀ █ █ █▀▀ █▀█▀█ █▀▀      ▓ ▓ █▀█ ▀▀█ ▀█▀
#  ▓░ █▀▓ ▓▀  █   ▓ ▓▀       ▀█▀ █▀▓ ▓▀▀  ▓░
#  ▀  ▀ ▀ ▀▀▀ ▀   ▀ ▀▀▀       ▀  ▀ ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Manager UI Styling ──
  mgr = {
    cwd = { fg = "#7aa2f7"; };
    synonyms = { fg = "#bb9af7"; };
    marker = { fg = "#9ece6a"; };
    selected = { bg = "#283457"; };
  };

  # ── Status Bar Styling ──
  status = {

    # Foreground and background colors for the opening status separator
    separator_open  = { fg = "#3b4261"; bg = "#1f2335"; };
    separator_close = { fg = "#3b4261"; bg = "#1f2335"; };
    mode_normal     = { fg = "#1d2021"; bg = "#7aa2f7"; bold = true; };
    mode_select     = { fg = "#1d2021"; bg = "#bb9af7"; bold = true; };
    mode_unset      = { fg = "#1d2021"; bg = "#f7768e"; bold = true; };
    # Text color and bold style for progress bar labels
    progress_label  = { fg = "#c0caf5"; bold = true; };
    progress_normal = { fg = "#7aa2f7"; bg = "#3b4261"; };
    progress_done   = { fg = "#9ece6a"; bg = "#3b4261"; };
    # Color for file permission type indicator
    permissions_t   = { fg = "#9ece6a"; };
    permissions_r   = { fg = "#e0af68"; };
    permissions_w   = { fg = "#f7768e"; };
    permissions_x   = { fg = "#7dcfff"; };
    permissions_s   = { fg = "#565f89"; };
  };

  # ── Filetype Highlighting ── 
  filetype = {
    rules = [
      { mime = "image/*"; fg = "#bb9af7"; }
      { mime = "video/*"; fg = "#ff9e64"; }
      { mime = "audio/*"; fg = "#ff9e64"; }
      { mime = "application/zip"; fg = "#e0af68"; }
      { mime = "application/pdf"; fg = "#f7768e"; }
      { url = "*.nix"; fg = "#7dcfff"; }
      { url = "*.md"; fg = "#7aa2f7"; }
    ];
  };
}
