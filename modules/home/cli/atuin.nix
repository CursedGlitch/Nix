{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀█ ▀█▀ █ █ ▀█▀ █▀▄█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    █▀▓  ▓░ █ ▓  ▓░ █  ▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀ ▀  ▀  ▀▀▀ ▀▀▀ ▀  ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
    forceOverwriteSettings = true;

    settings = {
      # ── Search ──
      search_mode = "fuzzy";
      filter_mode = "global";
      style = "compact";
      inline_height = 20;
      show_preview = true;
      # ── Local ──
      auto_sync = false;
      update_check = false;
      # ── Secrets ──
      history_filter = [ "^export .*(TOKEN|KEY|SECRET|PASSWORD)=" "^.*--password.*$" ];
    };
  };
}
