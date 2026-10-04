{ inputs, pkgs, ... }: {
# ========================================================================================================
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ █▀▄ █▀▀ █▀▄█      █▀▀ █   █ ▀█▀ ▀█▀ █▀▀ █ █      █▀▀ █▀█▀█ █ █ █   █▀█ ▀█▀ █▀█ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▓▀  █ ▓ ▓▀  █  ▓      ▀▀▓ █ █ ▓  ▓░  ▓░ ▓░  █▀▓      ▓▀  █   ▓ █ ▓ ▓░  █▀▓  ▓░ █ ▓ ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀▀ ▀▀  ▀▀▀ ▀  ▀      ▀▀▀ ▀▀▀▀▀ ▀▀▀  ▀  ▀▀▀ ▀ ▀      ▀▀▀ ▀   ▀ ▀▀▀ ▀▀▀ ▀ ▀  ▀  ▀▀▀ ▀ ▀
# ========================================================================================================
  nixpkgs.overlays = [ 
    inputs.eden.overlays.default
    (final: prev: {
      eden = prev.eden.overrideAttrs (oldAttrs: {
        NIX_CFLAGS_COMPILE = (oldAttrs.NIX_CFLAGS_COMPILE or "") + " -Wno-error=maybe-uninitialized -Wno-error=uninitialized";
      });
    })
  ];
  
  imports = [ inputs.eden.nixosModules.default ];

  programs.eden = {
    enable = true;
  };
}
