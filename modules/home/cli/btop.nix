{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▓ ▀█▀ █▀█ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓▀▄  ▓░ █ ▓ ▓▀
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀   ▀  ▀▀▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # Btop system monitor
  programs.btop = {
    enable = true;
    package = pkgs.btop-cuda;

    settings = {
      # ── Theme ──
      color_theme = "tokyo-night"; 
      theme_background = false; 
      vim_keys = true; 
      update_ms = 1000; 
      save_config_on_exit = false; 

      # ── CPU ──
      freq_mode = "range"; 

      # ── GPU ──
      shown_gpus = "nvidia intel"; 

      # ── Battery ──
      show_battery = true;
      show_battery_watts = true;

      # ── Mem/Dis ──
      show_disks = false; 

      # ── Process ──
      proc_filter_kernel = true; 
    };
  };
}
