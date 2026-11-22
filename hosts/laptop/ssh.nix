{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀▀ █▀▀ █ █
# █  ▓  ▓░ ▄▀▄    ▀▀▓ ▀▀▓ █▀▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  services.openssh = {
    enable = true;
    ports = [ 22 ];
    authorizedKeysInHomedir = true;                

    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
      X11Forwarding = false;
      MaxAuthTries = 3;
      LoginGraceTime = 30;
      AllowTcpForwarding = false;
      AllowAgentForwarding = false;
      # Only allow the interactive user to log in
      AllowUsers = [ "crowy" ];
      MaxSessions = 4;
      # Drop dead clients 
      ClientAliveInterval = 300;
      ClientAliveCountMax = 2;
    };
  };

  # ── SSH Client (Aliases) ──
  programs.ssh = {
    startAgent = true;
    extraConfig = ''
      AddKeysToAgent yes
      HashKnownHosts yes

      Host pc
          HostName 100.73.189.42  
          User crow

      Host laptop
          HostName 100.72.97.18
          User crowy
    '';
  };

  # ── Disable GCR SSH agent ──
  services.gnome.gcr-ssh-agent.enable = false;

  # ── Tailscale ──
  services.tailscale.enable = true;
  networking.firewall.trustedInterfaces = [ "tailscale0" ];
  networking.firewall.allowedUDPPorts = [ config.services.tailscale.port ];

  # ── Firewall ──
  networking.firewall.allowedTCPPorts = [ 22 ];

  # ── Programs ──
  environment.systemPackages = with pkgs; [ 
    openssh     # OpenSSH client and server utilities
    sshfs       # Filesystem client based on the SSH File Transfer Protocol
    mosh        # Mobile Shell tool & remote terminal connections over UDP
    tailscale   # Tailscale mesh VPN command-line client tooling
  ];
}
