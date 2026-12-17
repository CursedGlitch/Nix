{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀▀ █▀▀ █ █
# █  ▓  ▓░ ▄▀▄    ▀▀▓ ▀▀▓ █▀▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  services.openssh = {
    enable = true;
    authorizedKeysInHomedir = true;

    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
      X11Forwarding = false;
      MaxAuthTries = 3;
      LoginGraceTime = 30;
      AllowTcpForwarding = "local";
      AllowAgentForwarding = false;
      # Only allow the interactive user to log in
      AllowUsers = [ "crow" ];
      MaxSessions = 4;
      # Drop dead clients
      ClientAliveInterval = 300;
      ClientAliveCountMax = 2;
    };
  };

  # ── SSH Clients ──
  programs.ssh = {
    startAgent = true;
    extraConfig = ''
      AddKeysToAgent yes
      HashKnownHosts yes

      Host pc
          HostName crow.tail79212c.ts.net
          User crow

      Host laptop
          HostName crowy.tail79212c.ts.net
          User crowy
    '';
  };
  # ── Disable GCR SSH agent ──
  services.gnome.gcr-ssh-agent.enable = false;

  # ── Programs ──
  environment.systemPackages = with pkgs; [
    openssh   # OpenSSH client and server utilities
    sshfs     # Filesystem client based on the SSH File Transfer Protocol
    mosh      # Mobile Shell tool & remote terminal connections over UDP
  ];
}
