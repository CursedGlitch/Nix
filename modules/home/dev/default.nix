{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄ █▀▀ █ █ █▀▀ █   █▀█ █▀█ █▀█▀█ █▀▀ █▀▄█ ▀█▀
# █ ▓ ▓▀  █ ▓ ▓▀  ▓░  █ ▓ ▓▀  █   ▓ ▓▀  █  ▓  ▓░
# ▀▀  ▀▀▀ ▀▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀   ▀   ▀ ▀▀▀ ▀  ▀  ▀ 
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  home.packages = with pkgs; [

    # ── Programs ──
    godot_4
    librecad                                     # 2D CAD software for technical >
    libredwg
    qcad
    # ── Core Languages ── 
    gcc                                          # GNU Compiler Collection              
    (zulu25.override { enableJavaFX = true; })   # Java Development Kit version 25
    nodejs                                       # JavaScript runtime built on Chrome's V8 engine
    openjfx
    pnpm                                         # Fast, disk space efficient package manager
    python3                                      # Python programming language interpreter
    # ── Systems Programming ──             
    cargo                                        # Rust package manager
    go                                           # Go programming language compiler and tools
    php                                          # PHP scripting language
    rustc                                        # Rust compiler
    # ── Databases & API ──   
    httpie                                       # Command-line HTTP client as a user-friendly curl alternative
    sqlite                                       # C library that provides a lightweight disk-based database
    # ── Language Servers ──
    pyright                                      # Python 
    jdt-language-server                          # Java 
    ccls                                         # C/C++ 
    lua-language-server                          # Lua  
    jq                                           # JSON command-line processor
    nixd                                         # Nix 
    rust-analyzer                                # Rust
    typescript-language-server                   # TypeScript / JavaScript
    vscode-langservers-extracted                 # HTML / CSS / JSON / ESLint
    # ── Formatters ──
    nixfmt                                       # Nix  
    stylua                                       # Lua
  ];

  # ── Modules ──
  imports = [
   
    # Archive
    ./docker.nix
    ./opencode.nix
    ./vscode.nix
    ./red.nix
    # Folders
    ./nvim
  ];
}
