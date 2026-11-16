{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────>
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▄ █▀█ █▀▀ █ █ █▀▀ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      █ ▓ █ ▓ ▓░  ▓▀▄ ▓▀  ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀  ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────>
{
  home.packages = with pkgs; [
    docker-compose  # Multi-Container Orchestration Tool                              
    lazydocker      # TUI Dashboard              
    oxker           # Metrics & Monitoring Interface                           
    dive            # Docker image layers            
  ];

  programs.fish.shellAliases = {
    dc = "docker compose";
    dps = "docker ps --format 'table {{.Names}}\\t{{.Status}}\\t{{.Ports}}'";
    dlog = "docker logs -f";
    dex = "docker exec -it";
  };
}
