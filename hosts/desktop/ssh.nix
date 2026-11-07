{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█      █▀▀ █▀▀ █ █
# █  ▓  ▓░ ▄▀▄      ▀▀▓ ▀▀▓ █▀▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  services.openssh = {
    enable = true;
    ports = [ 22 ];
    authorizedKeysInHomedir = true; # Lee las claves desde ~/.ssh/authorized_keys
    openFirewall = true;

    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false; # Solo claves
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
      X11Forwarding = false;
      MaxAuthTries = 3;
    };
  };

  programs.ssh.startAgent = true;
  services.gnome.gcr-ssh-agent.enable = false;
  networking.firewall.allowedTCPPorts = [ 22 ];

  environment.systemPackages = with pkgs; [ openssh sshfs mosh ];
}
