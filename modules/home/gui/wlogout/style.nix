{ lib, imgs, ... }:

let
  palette = import ../../palette.nix;
  icons = [
    "lock"
    "logout"
    "shutdown"
    "reboot"
    "suspend"
    "hibernate"
  ];
  accents = {
    lock = palette.cyan;
    logout = palette.magenta;
    shutdown = palette.red;
    reboot = palette.orange;
    suspend = palette.blue;
    hibernate = palette.teal;
  };
in

''
  * {
    background-image: none;
    box-shadow: none;
    text-shadow: none;
  }

  window {
    background-color: rgba(${palette.rgb palette.bg_dark}, 0.72);
  }

  button {
    border: 1px solid rgba(${palette.rgb palette.fg}, 0.14);
    border-radius: 30px;
    color: ${palette.fg};
    background-color: rgba(${palette.rgb palette.surface}, 0.86);
    background-repeat: no-repeat;
    background-position: center;
    background-size: 46%;
    margin: 0;
    padding: 0;
    box-shadow: 0 10px 28px rgba(0, 0, 0, 0.32),
                inset 0 1px 0 rgba(255, 255, 255, 0.06);
    transition: all 160ms ease;
  }

  button:hover, button:focus {
    outline-style: none;
    border-color: rgba(${palette.rgb palette.blue}, 0.90);
    background-color: rgba(${palette.rgb palette.bg_highlight}, 0.96);
    color: ${palette.cyan};
    box-shadow: 0 0 0 2px rgba(${palette.rgb palette.blue}, 0.18),
                0 12px 32px rgba(${palette.rgb palette.blue}, 0.22);
  }

  button:active {
    outline-style: none;
    background-color: rgba(${palette.rgb palette.blue}, 0.35);
  }

  ${lib.concatMapStrings (icon: ''
    #${icon} {
      background-image: image(url("${imgs}/${icon}.png"));
    }

    #${icon}:hover, #${icon}:focus {
      border-color: rgba(${palette.rgb accents.${icon}}, 0.90);
      box-shadow: 0 0 0 2px rgba(${palette.rgb accents.${icon}}, 0.18),
                  0 12px 32px rgba(${palette.rgb accents.${icon}}, 0.22);
    }
  '') icons}
''
