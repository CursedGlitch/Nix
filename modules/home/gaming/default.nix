{ ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █▀█ █▀█▀█ ▀█▀ █▀▄█ █▀▀
# ▓░█ █▀▓ █   ▓  ▓░ █  ▓ ▓░█
# ▀▀▀ ▀ ▀ ▀   ▀ ▀▀▀ ▀  ▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── MangoHud ──
  programs.mangohud = {
    enable = true;
    settings = {
      fps = true;
      frametime = true;
      gpu_stats = true;
      cpu_stats = true;
      ram = true;
      vram = true;
      position = "top-center";
      font_size = 24;
      background_alpha = 0.5;
    };
  };

  # ── Modules ──
  imports = [
    ./osu.nix 
  ];
}
