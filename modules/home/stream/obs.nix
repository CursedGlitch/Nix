{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀█ █▀▓ █▀▀    █▀▀ ▀█▀ █ █ █▀▄ ▀█▀ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    █ ▓ ▓▀▄ ▀▀▓    ▀▀▓  ▓░ █ ▓ █ ▓  ▓░ █ ▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀ ▀▀  ▀▀▀    ▀▀▀  ▀  ▀▀▀ ▀▀  ▀▀▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      # ── Capture Wayland / Hyprland ──
      wlrobs                                                
      obs-wayland-hotkeys                                               

      # ── Audio y vídeo ──
      obs-pipewire-audio-capture
      obs-vkcapture
      obs-vaapi
      obs-backgroundremoval
      obs-gstreamer
      input-overlay

      # ── Opcional ──
      # obs-vertical-canvas # Vertical                               
      # obs-multi-rtmp      # Multistream
    ];
  };
}
