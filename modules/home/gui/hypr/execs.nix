{ config, pkgs, ... }:

{
  # ==========================
  # CONFIG
  # ==========================
  wayland.windowManager.hyprland.settings = {
    exec-once = [
      # Daemons & Background Services
      "awww-daemon &"
      "awww img /home/crow/Pictures/Wallpapers/reze3.jpg"
      "waybar -c /home/crow/Nix/modules/home/gui/waybar/config.jsonc -s /home/crow/Nix/modules/home/gui/waybar/style.css"
      "nm-applet --indicator"
      "dunst"
      
      # Keyring
      "gnome-keyring-daemon --start --components=pkcs11,secrets,ssh"
      "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP GNOME_KEYRING_CONTROL SSH_AUTH_SOCK"

      # Applications
      "spotify"
      "code"
      "steam"                       
      "discord"                     
      "hyprctl dispatch exec 'sleep 5 && telegram-desktop'"
    ];
  };
}
