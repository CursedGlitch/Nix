{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █ █ █▀█ █▀▀ ▀█▀ ▀█▀ ▓ ▓      █ █ █▀▀ ▓ ▓ █▀▓ ▀█▀ █▀▄█ █▀▄ █▀▀
# ▓░█ █▀▓ █ ▓ ▀▀▓  ▓░  ▓░ ▀█▀      ▓▀▄ ▓▀  ▀█▀ ▓▀▄  ▓░ █  ▓ █ ▓ ▀▀▓
# ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀  ▀   ▀   ▀       ▀ ▀ ▀▀▀  ▀  ▀▀  ▀▀▀ ▀  ▀ ▀▀  ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.ghostty.settings = {
    keybind = [
      "ctrl+shift+c=copy_to_clipboard"
      "ctrl+shift+v=paste_from_clipboard"
      "ctrl+t=new_tab"
      "ctrl+w=close_surface"
      "ctrl+page_down=next_tab"
      "ctrl+page_up=previous_tab"
      "ctrl+plus=increase_font_size:1"
      "ctrl+minus=decrease_font_size:1"
      "ctrl+0=reset_font_size"
    ];
  };
}
