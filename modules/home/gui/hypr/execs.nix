{ config, pkgs, ... }:
# ========================================================================================================
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄      █▀▀ ▓░█ █▀▀ █▀▀ █ █ ▀█▀ ▀█▀ █▀▄█ █▀▀
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓      ▓▀  ▄▀▄ ▓▀  ▓░  █ ▓  ▓░  ▓░ █  ▓ ▓░█
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀       ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀  ▀  ▀▀▀ ▀  ▀ ▀▀▀
# ========================================================================================================
{
  wayland.windowManager.hyprland.settings = {
    exec-once = [

      # Daemons & Background Services
      "awww-daemon &"
      "sleep 0.5 && if [ -f $HOME/.cache/current_wallpaper ]; then awww img $(cat $HOME/.cache/current_wallpaper); fi"
      "waybar -c /home/crow/Nix/modules/home/gui/waybar/config-hyprland.jsonc -s /home/crow/Nix/modules/home/gui/waybar/style.css"
      "nm-applet --indicator"
      "dunst"
      
      # Clipboard History Daemons
      "wl-paste --type text --watch cliphist store"
      "wl-paste --type image --watch cliphist store"
      
      #Keyring
      "gnome-keyring-daemon --start --components=pkcs11,secrets,ssh"
      "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP GNOME_KEYRING_CONTROL"
      
      #Applications
      "spotify"
      "code"
      "steam"                       
      "discord"                     
      "Telegram"
    ];
  };
}
