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

  # ── Lazygit ──
  programs.lazygit = {
    enable = true;
    settings = {
      gui = {
        theme = {
          activeBorderColor = [ "#7aa2f7" "bold" ]; 
          inactiveBorderColor = [ "#565f89" ];      
          optionsTextColor = [ "#7aa2f7" ];
          selectedLineBgColor = [ "#292e42" ];      
          selectedRangeBgColor = [ "#292e42" ];
          cherryPickedCommitBgColor = [ "#bb9af7" ]; 
          cherryPickedCommitFgColor = [ "#1a1b26" ];
          unstagedChangesColor = [ "#f7768e" ];     
        };
        nerdFontsVersion = "3"; 
      };
    };
  };

  # ── Delta ── 
  programs.delta = {
    enable = true;
    enableGitIntegration = true;    
  };
}
