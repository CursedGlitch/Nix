{ config, pkgs, ... }:

{
  # ==========================
  # DEVELOPMENT MODULE IMPORTS
  # ==========================
  imports = [
    ./anydesk.nix        
    ./claude.nix     
    ./docker.nix
    ./hermes.nix    
    ./lmstudio.nix         
    ./opencode.nix
    ./vscode.nix            
    ./wireshark.nix
    ./nvim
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
