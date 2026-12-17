let
  palette = import ../../palette.nix;
in

{
  # View & Rendering Settings
  adjust-open = "best-fit";
  font = "Hack Nerd Font 10";
  selection-clipboard = "clipboard";
  render-loading = true;

  # Scrolling & Zoom
  scroll-step = 40;
  zoom-step = 10;
  # Dual Page View Settings
  pages-per-row = 2;
  first-page-column = "1:1";

  # UI Spacing
  page-h-padding = 10;
  page-v-padding = 10;
  statusbar-h-padding = 10;
  statusbar-v-padding = 5;
  # Tittles
  window-title-basename = true;
  window-title-page = true;
  statusbar-basename = true;

  # Recolor Settings
  recolor = true;
  recolor-keephue = false;
  recolor-lightcolor = palette.bg;
  recolor-darkcolor = palette.blue;

  # Interface Palette
  default-bg = palette.bg;
  default-fg = palette.fg;
  statusbar-bg = palette.bg_dark;
  statusbar-fg = palette.blue;
  inputbar-bg = palette.bg_dark;
  inputbar-fg = palette.fg;
  notification-error-bg = palette.red;
  notification-error-fg = palette.bg;
  notification-warning-bg = palette.yellow;
  notification-warning-fg = palette.bg;
  highlight-color = palette.yellow;
  highlight-active-color = palette.cyan;
  completion-bg = palette.bg_dark;
  completion-fg = palette.fg;
  completion-highlight-bg = palette.search;
  completion-highlight-fg = palette.cyan;
}
