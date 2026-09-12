{ config, pkgs, ... }:

{
 # ==========================
 # PROGRAM
 # ==========================
 wayland.windowManager.hyprland = {
    enable = true;
    configType = "hyprlang";
  };
}
