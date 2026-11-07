{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█      █▀▀ █▀▀ █ █
# █  ▓  ▓░ ▄▀▄      ▀▀▓ ▀▀▓ █▀▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── SSH Server ──
  services.openssh = {
    enable = true;
    # Default port 
    ports = [ 22 ];
    # Security best practices
    settings = {
      LogLevel = "INFO";                  
      PermitRootLogin = "no";              # Never allow direct root login
      PasswordAuthentication = false;      # SSH keys only
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
      X11Forwarding = false;               # Disable X11 forwarding if unused
      AllowAgentForwarding = true;         # Useful for hopping between hosts
      AllowTcpForwarding = true;           # SSH tunnels
      MaxAuthTries = 3;
      ClientAliveInterval = 300;           # 5 min
      ClientAliveCountMax = 2;
    };
    # Automatically open the port in the firewall
    openFirewall = true;
  };

  services.openssh.authorizedKeysInHomedir = true;
  # ── SSH Client ──
  programs.ssh = {
    startAgent = true;                     # Keep SSH agent running for the user
  };

  # ── Disable GCR SSH agent ──
  services.gnome.gcr-ssh-agent.enable = false;

  # ── Firewall ──
  networking.firewall.allowedTCPPorts = [ 22 ];

  # ── Programs ──
  environment.systemPackages = with pkgs; [
    openssh                                # SSH client and server
    sshfs                                  # Mount remote filesystems over SSH
    mosh                                   # Latency-tolerant remote shell
  ];
}
