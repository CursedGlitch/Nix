{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █ █ █▀█ █▀▀ ▀█▀ ▀█▀ ▓ ▓      █▀▀ █▀▀ ▀█▀ ▀█▀ ▀█▀ █▀▄█ █▀▀ █▀▀
# ▓░█ █▀▓ █ ▓ ▀▀▓  ▓░  ▓░ ▀█▀      ▀▀▓ ▓▀   ▓░  ▓░  ▓░ █  ▓ ▓░█ ▀▀▓
# ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀  ▀   ▀   ▀       ▀▀▀ ▀▀▀  ▀   ▀  ▀▀▀ ▀  ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.ghostty.settings = {
    # ── Visuales y opacidad ──
    background-opacity = 0.85;
    background-blur = true;
    window-padding-x = 12;
    window-padding-y = 12;
    window-padding-balance = true;
    window-decoration = "none";
    window-width = 120;
    window-height = 36;

    # ── Scroll & Mouse ──
    mouse-scroll-multiplier = "precision:3,discrete:5";
    mouse-hide-while-typing = true;

    # ── Cursor ──
    cursor-style = "bar";
    cursor-style-blink = true;

    # ── Scrollback ──
    scrollback-limit-lines = 10000;

    # ── UX ──
    confirm-close-surface = false;
    copy-on-select = "none";
    clipboard-read = "allow";
    gtk-single-instance = true;
  };
}
