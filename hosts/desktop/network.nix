{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█      █▀▄█ █▀▀ ▀█▀ █   █ █▀█ █▀█ █ █
# █  ▓  ▓░ ▄▀▄      █  ▓ ▓▀   ▓░ █ █ ▓ █ ▓ ▓▀▄ ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀      ▀  ▀ ▀▀▀  ▀  ▀▀▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Hostname ──
  networking.hostName = "crow";

  # ── TCP Congestion Control (BBR) ──
  boot.kernelModules = [ "tcp_bbr" ];
  boot.kernel.sysctl = {
    "net.core.default_qdisc" = "fq";
    "net.ipv4.tcp_congestion_control" = "bbr";
  };

  # ── Wi-Fi ──
  networking.wireless.iwd = {
    enable = true;
    settings = {
      General = {
        EnableNetworkConfiguration = true;
      };
    };
  };

  # ── Firewall ──
  networking.firewall = {
    enable = true;
    allowPing = true;
    checkReversePath = "loose";
    allowedTCPPorts = [ 53317 ];
    allowedUDPPorts = [ 53317 ];
    # Tailscale direct connections
    interfaces."tailscale0".allowedUDPPortRanges = [
      {
        from = 60000;
        to = 61000;
      }
    ];
  };

  # ── Tailscale ──
  services.tailscale = {
    enable = true;
    openFirewall = true;
    authKeyFile = config.sops.secrets.tailscale_auth_key.path;
    extraUpFlags = [ "--operator=crow" "--ssh" ];
    extraSetFlags = [ "--operator=crow" "--ssh" ];
  };

  # ── Packages ──
  environment.systemPackages = with pkgs; [
    tailscale    # Tailscale mesh VPN 
  ];
}
