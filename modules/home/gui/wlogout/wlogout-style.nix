{ pkgs }:

''
  * {
    font-family: "Hack Nerd Font", sans-serif;
    background-image: none;
    transition: 20ms cubic-bezier(.1, 0, 0, 1);
  }

  window {
    background-color: rgba(26, 27, 38, 0.85);
    margin: 50px;
  }

  grid {
    margin: 100px;
    spacing: 20px;
  }

  button {
    color: #c0caf5;
    background-color: #24283b;
    border: 2px solid #414868;
    border-radius: 16px;
    box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2);
    margin: 15px;
    padding: 30px;
    font-size: 16px;
    background-repeat: no-repeat;
    background-position: center;
    background-size: 25%;
  }

  button:focus, button:active, button:hover {
    background-color: #3d59a1;
    border-color: #7aa2f7;
    color: #7aa2f7;
    outline: none;
  }

  #lock {
    background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/lock.png"));
  }
  #hibernate {
    background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/hibernate.png"));
  }
  #logout {
    background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/logout.png"));
  }
  #suspend {
    background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/suspend.png"));
  }
  #shutdown {
    background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/shutdown.png"));
  }
  #reboot {
    background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/reboot.png"));
  }
''
