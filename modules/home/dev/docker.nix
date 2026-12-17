{ pkgs, ... }:
# ───────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▄ █▀█ █▀▀ █ █ █▀▀ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    █ ▓ █ ▓ ▓░  ▓▀▄ ▓▀  ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀  ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀ ▀
# ───────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Programs ──
  home.packages = with pkgs; [
    docker-compose   # Multi-Container Orchestration Tool
    lazydocker       # TUI Dashboard
    oxker            # Metrics & Monitoring Interface
    dive             # Docker image layers
  ];
}
