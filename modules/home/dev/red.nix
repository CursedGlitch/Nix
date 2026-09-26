{ pkgs, ... }:
# ========================================================================================================
# █▀▄█ █▀▀ ▀█▀ █   █ █▀█ █▀█ █ █      █▀█ █▀█ █▀▀ █ █ █▀█ █▀▀ █▀▀ █▀▀
# █  ▓ ▓▀   ▓░ █ █ ▓ █ ▓ ▓▀▄ ▓▀▄      ▓▀  █▀▓ ▓░  ▓▀▄ █▀▓ ▓░█ ▓▀  ▀▀▓
# ▀  ▀ ▀▀▀  ▀  ▀▀▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀      ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀
# ========================================================================================================
{
  home.packages = with pkgs; [
    nmap         # Network exploration tool and security scanner
    netscanner   # Network exploration tool and security scanner
    tcpdump      # Powerful command-line packet analyzer / sniffer
    whois        # Client for WHOIS domain registration
    whosthere    # Network IP / host information lookup tool
    wireshark
  ];
}
