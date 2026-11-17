{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █ █ ▀█▀ ▀█▀ ▀█▀ ▓ ▓      █ █ █▀▀ ▓ ▓ █▀▓ ▀█▀ █▀▄█ █▀▄ ▀█▀ █▀▄█ █▀▀ █▀▀
# ▓▀▄  ▓░  ▓░  ▓░ ▀█▀      ▓▀▄ ▓▀  ▀█▀ ▓▀▄  ▓░ █  ▓ █ ▓  ▓░ █  ▓ ▓░█ ▀▀▓
# ▀ ▀ ▀▀▀  ▀   ▀   ▀       ▀ ▀ ▀▀▀  ▀  ▀▀  ▀▀▀ ▀  ▀ ▀▀  ▀▀▀ ▀  ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.kitty.extraConfig = ''
    # ── Tabs ──
    map --allow-fallback=shifted,ascii ctrl+shift+t new_tab_with_cwd
    # Close
    map --allow-fallback=shifted,ascii ctrl+shift+w close_tab
    map --allow-fallback=shifted,ascii ctrl+shift+x close_window

    # ── Splits ──
    map --allow-fallback=shifted,ascii ctrl+shift+o launch --location=vsplit --cwd=current
    map --allow-fallback=shifted,ascii ctrl+shift+e launch --location=hsplit --cwd=current
    # Zoom
    map --allow-fallback=shifted,ascii ctrl+shift+enter toggle_layout stack
    map ctrl+alt+up neighboring_window up
    map ctrl+alt+down neighboring_window down
    map ctrl+alt+left neighboring_window left
    map ctrl+alt+right neighboring_window right

    # ── Fuente ──
    map ctrl+equal change_font_size all +2.0
    map ctrl+minus change_font_size all -2.0
    map ctrl+0 change_font_size all 14.0
  '';
}
