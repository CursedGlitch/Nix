{ lib, imgs, ... }:
let
  icons = [
    "lock"
    "logout"
    "shutdown"
    "reboot"
    "suspend"
    "hibernate"
  ];
in
''
  * {
    background-image: none;
    box-shadow: none;
    text-shadow: none;
  }

  window {
    background-color: rgba(26, 27, 38, 0.75);
  }

  button {
    border: none;
    border-radius: 0;
    color: #c0caf5;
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
    background-color: rgba(59, 66, 97, 0.55);
    color: #7dcfff;
  }

  button:focus {
    outline-style: none;
    background-color: rgba(59, 66, 97, 0.85);
    color: #7dcfff;
  }

  button:active {
    outline-style: none;
    background-color: rgba(122, 162, 247, 0.35);
  }

  label {
    margin-top: 4px;
    letter-spacing: 0.5px;
  }

  ${lib.concatMapStrings (icon: ''
    #${icon} {
      background-image: image(url("${imgs}/${icon}.png"));
    }
  '') icons}
''
