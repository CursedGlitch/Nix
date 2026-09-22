{ config, pkgs, ... }:
# ========================================================================================================
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▄ █▀█ █▀▀ █ █ █▀▀ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      █ ▓ █ ▓ ▓░  ▓▀▄ ▓▀  ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀  ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀ ▀
# ========================================================================================================
{
  home.packages = with pkgs; [
    docker          # Core Container 
    docker-compose  # Multi-Container Orchestration Tool
    lazydocker      # TUI Dashboard 
    ctop            # Metrics & Monitoring Interface
    dive            # Docker image layers
  ];
}
