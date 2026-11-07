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
    authorizedKeysInHomedir = true;                

    settings = {
      PermitRootLogin = "no";            
      PasswordAuthentication = false;    
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
      X11Forwarding = false;             
      MaxAuthTries = 3;
    };
  };

  # ── SSH Client ──
  programs.ssh = {
    startAgent = true;                   
  };

  # ── Disable GCR SSH agent ──
  services.gnome.gcr-ssh-agent.enable = false; 
  # ── Firewall ──
  networking.firewall.allowedTCPPorts = [ 22 ];

  # ── Programs ──
  environment.systemPackages = with pkgs; [ 
    openssh                              # SSH client and server
    sshfs                                # Mount remote filesystems over SSH
    mosh                                 # Latency-tolerant remote shell
  ];
}
