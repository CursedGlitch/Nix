{ lib, imgs, ... }:

let
  palette = import ../../palette.nix;
  icons = [ "lock" "logout" "shutdown" "reboot" "suspend" "hibernate" ];
in

''
  * {
    background-image: none;
    box-shadow: none;
    text-shadow: none;
  }

  window {
    background-color: rgba(${palette.rgb palette.bg}, 0.75);
  }

  button {
    border: none;
    border-radius: 0;
    color: ${palette.fg};
    background-color: rgba(0, 0, 0, 0.0);
    background-repeat: no-repeat;
    background-position: center;
    background-size: 22%;
    margin: 6px;
    font-family: "Hack Nerd Font";
    font-size: 13px;
    font-weight: 500;
  }

  button:hover {
    outline-style: none;
    background-color: rgba(${palette.rgb palette.search}, 0.55);
    color: ${palette.cyan};
  }

  button:focus {
    outline-style: none;
    background-color: rgba(${palette.rgb palette.search}, 0.85);
    color: ${palette.cyan};
  }

  button:active {
    outline-style: none;
    background-color: rgba(${palette.rgb palette.blue}, 0.35);
  }

  ${lib.concatMapStrings (icon: ''
    #${icon} {
      background-image: image(url("${imgs}/${icon}.png"));
    }
  '') icons}
''
