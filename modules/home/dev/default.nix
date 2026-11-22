{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄ █▀▀ █ █ █▀▀ █   █▀█ █▀█ █▀█▀█ █▀▀ █▀▄█ ▀█▀
# █ ▓ ▓▀  █ ▓ ▓▀  ▓░  █ ▓ ▓▀  █   ▓ ▓▀  █  ▓  ▓░
# ▀▀  ▀▀▀ ▀▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀   ▀   ▀ ▀▀▀ ▀  ▀  ▀  
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  home.packages = with pkgs; [

    # ── Programs ──
    godot_4                                      # Videogame development motor
    # ── Core Languages ── 
    gcc                                          # GNU Compiler Collection              
    (zulu25.override { enableJavaFX = true; })   # Java Development Kit version 25
    nodejs                                       # JavaScript runtime 
    openjfx                                      # OpenJFX (JavaFX) rich client application toolkit
    pnpm                                         # Package manager
    python3                                      # Python programming language interpreter
    # ── Systems Programming ──             
    cargo                                        # Rust package manager
    go                                           # Go programming language compiler and tools
    php                                          # PHP scripting language
    rustc                                        # Rust compiler
    # ── Databases & API ──   
    httpie                                       # Curl alternative
    sqlite                                       # C library 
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
    gopls                                        # Go
    bash-language-server                         # Bash
    # ── Formatters ──
    nixfmt                                       # Nix
    stylua                                       # Lua
    rustfmt                                      # Rust
    clang-tools                                  # C / C++ (clang-format)
    ruff                                         # Python
    prettier                                     # JS / TS / JSON / CSS / HTML / YAML / Markdown
    # ── Treesitter ──
    tree-sitter                                  # Treesitter CLI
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
