{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄ █▀▀ █ █ █▀▀ █   █▀█ █▀█ █▀█▀█ █▀▀ █▀▄█ ▀█▀
# █ ▓ ▓▀  █ ▓ ▓▀  ▓░  █ ▓ ▓▀  █   ▓ ▓▀  █  ▓  ▓░
# ▀▀  ▀▀▀ ▀▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀   ▀   ▀ ▀▀▀ ▀  ▀  ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  home.packages = with pkgs; [

    # ── Programs ──
    bruno
    godot_4                                      # Videogame development motor
    warp-terminal
    # ── Core Languages ──
    gcc                                          # GNU Compiler Collection
    (zulu25.override { enableJavaFX = true; })   # Java Development Kit
    nodejs                                       # JavaScript runtime
    openjfx                                      # OpenJFX (JavaFX) toolkit
    pnpm                                         # Package manager
    python3                                      # Python language interpreter
    # ── Systems Programming ──
    cargo                                        # Rust package manager
    go                                           # Go language compiler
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
    typescript-language-server                   # TypeScript/JavaScript
    vscode-langservers-extracted                 # HTML/CSS/JSON/ESLint
    gopls                                        # Go
    bash-language-server                         # Bash
    # ── Formatters ──
    nixfmt                                       # Nix
    stylua                                       # Lua
    rustfmt                                      # Rust
    clang-tools                                  # C / C++
    ruff                                         # Python
    prettier                                     # JS/TS/JSON/CSS/HTML/YAML/Markdown
    # ── Treesitter ──
    tree-sitter                                  # Treesitter CLI
  ];

  # ── Modules ──
  imports = [

    # Archive
    ./docker.nix
    ./hermes.nix
    ./opencode.nix
    ./vscode.nix
    ./red.nix
    ./zed.nix
    # Folders
    ./nvim
  ];
}
