{ config, pkgs, ... }:

{
  # ==========================
  # DEVELOPMENT MODULE IMPORTS
  # ==========================
  imports = [
    ./vscode.nix
    ./docker.nix
    ./claude.nix
    ./opencode.nix
    ./nvim
    ./lmstudio.nix
    ./wireshark.nix
    ./anydesk.nix
    ./hermes.nix
  ];

  # ==========================
  # PROGRAMMING LANGUAGES & RUNTIMES
  # ==========================
  home.packages = with pkgs; [
    # Core languages & compilers
    python3
    gcc
    jdk
    nodejs
    # Node.js package management
    pnpm
    # Systems programming & backend languages
    rustup
    go
    php
    # Databases & API testing tools
    sqlite
    httpie
  ];
}
