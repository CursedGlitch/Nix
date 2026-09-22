{ config, pkgs, ... }:
# ========================================================================================================
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ ▀█▀ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▓░█  ▓░  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀▀ ▀▀▀  ▀ 
# ========================================================================================================
{
  programs.git = {
    enable = true;
    
  # Core Configuration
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
    };
  };
}
