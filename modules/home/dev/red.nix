{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ █▀▀ ▀█▀ █   █ █▀█ █▀█ █ █      █▀█ █▀█ █▀▀ █ █ █▀█ █▀▀ █▀▀ █▀▀
# █  ▓ ▓▀   ▓░ █ █ ▓ █ ▓ ▓▀▄ ▓▀▄      ▓▀  █▀▓ ▓░  ▓▀▄ █▀▓ ▓░█ ▓▀  ▀▀▓
# ▀  ▀ ▀▀▀  ▀  ▀▀▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀      ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  home.packages = with pkgs; [
    bandwhich
    ethtool
    iw
    mtr
    nmap         # Network exploration tool and security scanner
    netscanner   # Network exploration tool and security scanner
    tcpdump      # Powerful command-line packet analyzer / sniffer
    whois        # Client for WHOIS domain registration
    wireshark    # Network packet & protocol analyzer graphical tool
  ];
}
