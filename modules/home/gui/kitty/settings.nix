{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ ▀█▀ ▀█▀ ▀█▀ ▓ ▓    █▀▀ █▀▀ ▀█▀ ▀█▀ ▀█▀ █▀▄█ █▀▀ █▀▀
# ▓▀▄  ▓░  ▓░  ▓░ ▀█▀    ▀▀▓ ▓▀   ▓░  ▓░  ▓░ █  ▓ ▓░█ ▀▀▓
# ▀ ▀ ▀▀▀  ▀   ▀   ▀     ▀▀▀ ▀▀▀  ▀   ▀  ▀▀▀ ▀  ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in

{
  programs.kitty.settings = {

    # ── Visual & Layout ──
    background_opacity = "0.85";
    window_padding_width = 12;
    hide_window_decorations = "yes";
    text_composition_strategy = "1.0 0";
    remember_window_size = "no";
    initial_window_width = 1100;
    initial_window_height = 650;

    # ── Liga ──
    font_features = "* +liga +calt";

    # ── Window Split Borders ──
    active_border_color = palette.blue;
    inactive_border_color = palette.search;
    # ── Tab Bar ──
    tab_bar_style = "powerline";
    tab_powerline_style = "slanted";
    tab_title_template = "{index}: {title}";
    # ── Scrollback Buffer & Mouse ──
    scrollback_lines = 10000;
    wheel_scroll_multiplier = 5.0;

    # ── UX Tweaks ──
    enable_audio_bell = false;
    confirm_os_window_close = 0;
    shell_integration = "enabled";
    url_style = "curly";
    strip_trailing_spaces = "smart";
    # ── Cursor & Trail Animation ──
    cursor_shape = "beam";
    cursor_trail = 3;
    cursor_trail_decay = "0.01 0.15";
    cursor_trail_start_threshold = 2;
  };
}
