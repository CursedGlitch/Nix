{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▀ ▀█▀ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓░█  ▓░  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀ ▀▀▀  ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../palette.nix;
in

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
          activeBorderColor = [ palette.blue "bold" ];
          inactiveBorderColor = [ palette.comment ];
          optionsTextColor = [ palette.blue ];
          selectedLineBgColor = [ palette.bg_highlight ];
          selectedRangeBgColor = [ palette.bg_highlight ];
          cherryPickedCommitBgColor = [ palette.magenta ];
          cherryPickedCommitFgColor = [ palette.bg ];
          unstagedChangesColor = [ palette.red ];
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
