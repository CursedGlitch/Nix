{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ █▀▀ ▀█▀ █   █ █▀█ █▀█ █ █    █▀█ █▀█ █▀▀ █ █ █▀█ █▀▀ █▀▀ █▀▀
# █  ▓ ▓▀   ▓░ █ █ ▓ █ ▓ ▓▀▄ ▓▀▄    ▓▀  █▀▓ ▓░  ▓▀▄ █▀▓ ▓░█ ▓▀  ▀▀▓
# ▀  ▀ ▀▀▀  ▀  ▀▀▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀    ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  home.packages = with pkgs; [
    bandwhich    # CLI displaying current network utilization by process
    ethtool      # Querying & Controlling network driver and hardware
    iw           # Controlling wireless devices using nl80211
    mtr          # Network diagnostic tool combining traceroute & ping
    mitmproxy    # Interactive TLS-capable proxy for inspecting and modifying HTTP/HTTPS traffic
    nmap         # Network exploration tool and security scanner
    netscanner   # Network exploration tool and security scanner
    rustscan     # Fast port scanner that feeds discovered open ports into Nmap
    tcpdump      # Powerful command-line packet analyzer / sniffer
    whois        # Client for WHOIS domain registration
    wireshark    # Network packet & protocol analyzer graphical tool
  ];
}
