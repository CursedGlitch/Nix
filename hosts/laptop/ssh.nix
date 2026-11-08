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
      LoginGraceTime = 30;
      AllowTcpForwarding = false;
      AllowAgentForwarding = false;
    };
  };

  # ── SSH Client ──
  programs.ssh = {
    startAgent = true;
    # SSH Client Config (Aliases)
    extraConfig = ''
      AddKeysToAgent yes
      HashKnownHosts yes

      Host pc
          HostName 192.168.0.116
          User crow

      Host laptop
          HostName 192.168.0.117
          User crowy
    '';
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
