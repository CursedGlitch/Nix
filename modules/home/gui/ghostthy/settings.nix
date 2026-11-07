{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █ █ █▀█ █▀▀ ▀█▀ ▀█▀ ▓ ▓      █▀▀ █▀▀ ▀█▀ ▀█▀ ▀█▀ █▀▄█ █▀▀ █▀▀
# ▓░█ █▀▓ █ ▓ ▀▀▓  ▓░  ▓░ ▀█▀      ▀▀▓ ▓▀   ▓░  ▓░  ▓░ █  ▓ ▓░█ ▀▀▓
# ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀  ▀   ▀   ▀       ▀▀▀ ▀▀▀  ▀   ▀  ▀▀▀ ▀  ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.ghostty.settings = {
    # ── Visuals and opacity ──
    background-opacity = 0.85;
    window-padding-x = 12;
    window-padding-y = 12;
    window-decoration = "none";

    # ── Window dimensions ──
    window-width = 1100;
    window-height = 650;

    # ── Scroll and mouse behavior ──
    mouse-scroll-multiplier = 5.0;

    # ── Notifications and UX ──
    confirm-close-surface = false;
    
    copy-on-select = "false"; 
  };
}
