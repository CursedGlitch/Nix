{ pkgs, ... }:

{
  # ==========================
  # PACKAGES 
  # ==========================
  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      obs-vkcapture
      obs-pipewire-audio-capture
      obs-vaapi
      obs-backgroundremoval
      obs-gstreamer
      wlrobs
      input-overlay
    ];
  };
}
