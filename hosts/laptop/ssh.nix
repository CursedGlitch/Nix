{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀▀ █▀▀ █ █
# █  ▓  ▓░ ▄▀▄    ▀▀▓ ▀▀▓ █▀▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────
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
          HostName crow.tail79212c.ts.net
          User crow

      Host laptop
          HostName crowy.tail79212c.ts.net
          User crowy
    '';
  };

  # ── Disable GCR SSH agent ──
  services.gnome.gcr-ssh-agent.enable = false;

  # ── Tailscale ──
  services.tailscale = {
    enable = true;
    openFirewall = true; 
    authKeyFile = config.sops.secrets.tailscale_auth_key.path;
    extraUpFlags = [ "--operator=crowy" "--ssh" ]; 
    extraSetFlags = [ "--operator=crowy" "--ssh" ];
  };

  # ── Firewall ──
  networking.firewall.allowedTCPPorts = [ 22 ];
  networking.firewall.interfaces."tailscale0" = {
    allowedUDPPortRanges = [
      {
        from = 60000;
        to = 61000;
      }
    ];
  };

  # ── Programs ──
  environment.systemPackages = with pkgs; [
    openssh     # OpenSSH client and server utilities
    sshfs       # Filesystem client SSH File Transfer Protocol
    mosh        # Mobile Shell tool & remote terminal connections 
    tailscale   # Tailscale mesh VPN command-line client tooling
  ];
}
