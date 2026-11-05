{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ ▀█▀ ▀█▀ ▀█▀ ▓ ▓      █ █ █▀▀ ▓ ▓ █▀▓ ▀█▀ █▀▄█ █▀▄ ▀█▀ █▀▄█ █▀▀ █▀▀
# ▓▀▄  ▓░  ▓░  ▓░ ▀█▀      ▓▀▄ ▓▀  ▀█▀ ▓▀▄  ▓░ █  ▓ █ ▓  ▓░ █  ▓ ▓░█ ▀▀▓
# ▀ ▀ ▀▀▀  ▀   ▀   ▀       ▀ ▀ ▀▀▀  ▀  ▀▀  ▀▀▀ ▀  ▀ ▀▀  ▀▀▀ ▀  ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.kitty.extraConfig = ''
    map ctrl+c copy_or_interrupt
    map ctrl+v paste_from_clipboard
    map ctrl+t new_tab_with_cwd
    map ctrl+w close_tab
    map ctrl+tab next_tab
    map ctrl+shift+tab previous_tab
    map ctrl+shift+h show_scrollback
    map ctrl+equal change_font_size all +2.0
    map ctrl+minus change_font_size all -2.0
    map ctrl+0 change_font_size all 14.0
    
    # ── Window Splits ──
    map ctrl+\ launch --location=vsplit --cwd=current
    map ctrl+shift+\ launch --location=hsplit --cwd=current
    map ctrl+shift+x close_window
    map ctrl+shift+l next_layout
    map ctrl+up neighboring_window up
    map ctrl+down neighboring_window down
    map ctrl+left neighboring_window left
    map ctrl+right neighboring_window right
  '';
}
