{ pkgs, ... }:
{
  home.packages = with pkgs; [
    wleave # has nicer images that wlogout
  ];
  programs.wlogout = {
    enable = true;
    layout = [
      {
        label = "lock";
        action = "hyprlock";
        text = "Lock";
        keybind = "l";
      }
      {
        label = "logout";
        action = "hyprctl dispatch exit";
        text = "Logout";
        keybind = "e";
      }
      {
        label = "shutdown";
        action = "systemctl poweroff";
        text = "Shutdown";
        keybind = "s";
      }
      {
        label = "reboot";
        action = "systemctl reboot";
        text = "Reboot";
        keybind = "r";
      }
      {
        label = "suspend";
        action = "systemctl suspend";
        text = "Suspend";
        keybind = "u";
      }
      {
        label = "hibernate";
        action = "systemctl hibernate";
        text = "Hibernate";
        keybind = "h";
      }
    ];

    style = ''    
      * {
        background-image: none;
        box-shadow: none;
      }

      window {
        background-color: rgba(26, 27, 38, 0.8);
      }

      button {
        border-radius: 0;
        border: none;
        text-decoration-color: #c0caf5;
        color: #c0caf5;
        background-color: rgba(0, 0, 0, 0.0);
        background-repeat: no-repeat;
        background-position: center;
        background-size: 25%;
        margin: 0px;
      }

      button:focus {
        background-color: rgba(0, 0, 0, 0.0);
        outline-style: none;
      }

      button:active, button:hover {
        outline-style: none;
        background-color: #3b4261;
      }

      #lock {
        background-image: image(url("${pkgs.wleave}/share/wleave/icons/lock.svg")); 
      }

      #logout {
        background-image: image(url("${pkgs.wleave}/share/wleave/icons/logout.svg"));
      }

      #shutdown {
        background-image: image(url("${pkgs.wleave}/share/wleave/icons/shutdown.svg"));
      }

      #reboot {
        background-image: image(url("${pkgs.wleave}/share/wleave/icons/reboot.svg"));
      }

      #suspend {
        background-image: image(url("${pkgs.wleave}/share/wleave/icons/suspend.svg"));
      }

      #hibernate {
        background-image: image(url("${pkgs.wleave}/share/wleave/icons/hibernate.svg"));
      }
    '';

  };
}
