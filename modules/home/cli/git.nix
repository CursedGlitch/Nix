{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ ▀█▀ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▓░█  ▓░  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀▀ ▀▀▀  ▀ 
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.git = {
    enable = true;

    # ── Core Configuration ──
    settings = {
      user = {
        name = "CursedGlitch";
        email = "user@example.com";
      };
      # Repository 
      init = {
        defaultBranch = "main";
      };
      # Pull Configuration
      pull = {
        rebase = true;
      };

      # ── Aliases ──
      alias = {
        s = "status";
        a = "add";
        aa = "add .";
        c = "commit -m";
        p = "push";
        pl = "pull";
        l = "log --oneline --graph --decorate --all";
      };
    };
  };

  # ── Delta ── 
  programs.delta = {
    enable = true;
    enableGitIntegration = true;    
  };
}
