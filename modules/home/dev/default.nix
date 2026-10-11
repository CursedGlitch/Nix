{ config, pkgs, ... }:
# ========================================================================================================
# █▀▄ █▀▀ █ █ █▀▀ █   █▀█ █▀█ █▀█▀█ █▀▀ █▀▄█ ▀█▀
# █ ▓ ▓▀  █ ▓ ▓▀  ▓░  █ ▓ ▓▀  █   ▓ ▓▀  █  ▓  ▓░
# ▀▀  ▀▀▀ ▀▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀   ▀   ▀ ▀▀▀ ▀  ▀  ▀ 
# ========================================================================================================
{
  home.packages = with pkgs; [

    # Programs
    anydesk
    godot_4
    github-desktop                                # Graphical client GitHub 
    rustdesk-flutter

    # Core languages & compilers
    gcc                                          # GNU Compiler Collection (C, C++, etc.)
    (zulu25.override { enableJavaFX = true; })   # Java Development Kit version 25
    nodejs                                       # JavaScript runtime built on Chrome's V8 engine
    openjfx
    pnpm                                         # Fast, disk space efficient package manager
    python3                                      # Python programming language interpreter
    python3Packages.setuptools                   # Easily build and distribute Python packages

    # Systems programming & backend languages
    go                                           # Go programming language compiler and tools
    php                                          # PHP scripting language
    rustup                                       # Toolchain installer for the Rust programming language

    # Databases & API testing tools
    httpie                                       # Command-line HTTP client as a user-friendly curl alternative
    sqlite                                       # C library that provides a lightweight disk-based database

    # Language Servers
    pyright                                      # Python 
    jdt-language-server                          # Java 
    ccls                                         # C/C++ 
    lua-language-server                          # Lua 
    typescript-language-server                   # TS/JS 
    jq                                           # JSON command-line processor
    nixd                                         # Nix 
    vscode-langservers-extracted                 # HTML / CSS / JSON / ESLint 
  ];

  # ==========================
  # IMPORTS
  # ==========================
  imports = [
   
    # Archive
    ./claude.nix
    ./docker.nix
    ./hermes.nix
    ./lmstudio.nix
    ./opencode.nix
    ./vscode.nix
    ./red.nix

    # Folders
    ./nvim
  ];
}
