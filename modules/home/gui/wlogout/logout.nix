{ config, pkgs, ... }:

{
  programs.wlogout = {
    enable = true;
    package = pkgs.wlogout;

    layout = [
      {
        label = "lock";
        action = "loginctl lock-session";
        text = "Bloquear";
        keybind = "l";
      },
      {
        label = "hibernate";
        action = "systemctl hibernate";
        text = "Hibernar";
        keybind = "h";
      },
      {
        label = "logout";
        action = "hyprctl dispatch exit";
        text = "Salir";
        keybind = "e";
      },
      {
        label = "shutdown";
        action = "systemctl poweroff";
        text = "Apagar";
        keybind = "s";
      },
      {
        label = "suspend";
        action = "systemctl suspend";
        text = "Suspender";
        keybind = "u";
      },
      {
        label = "reboot";
        action = "systemctl reboot";
        text = "Reiniciar";
        keybind = "r";
      }
    ];

    style = import ./wlogout-style.nix { inherit pkgs; };
  };
}
