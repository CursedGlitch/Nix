{ pkgs, ... }:
''
  * {
    background-image: none;
    box-shadow: none;
  }

  window {
    background-color: rgba(26, 27, 38, 0.6);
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
    background-image: image(url("/home/crow/Nix/modules/home/gui/wlogout/imgs/lock.png")); 
  }

  #logout {
    background-image: image(url("/home/crow/Nix/modules/home/gui/wlogout/imgs/logout.png"));
  }

  #shutdown {
    background-image: image(url("/home/crow/Nix/modules/home/gui/wlogout/imgs/shutdown.png"));
  }

  #reboot {
    background-image: image(url("/home/crow/Nix/modules/home/gui/wlogout/imgs/reboot.png"));
  }

  #suspend {
    background-image: image(url("/home/crow/Nix/modules/home/gui/wlogout/imgs/suspend.png"));
  }

  #hibernate {
    background-image: image(url("/home/crow/Nix/modules/home/gui/wlogout/imgs/hibernate.png"));
  }
''
