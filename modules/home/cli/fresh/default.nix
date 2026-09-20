{ pkgs, ... }:

{
  home.packages = [
    pkgs.fresh-editor
    pkgs.pyright
    pkgs.ccls
    pkgs.jdt-language-server
    pkgs.nixd
    pkgs.lua-language-server
    pkgs.vscode-langservers-extracted
  ];

  home.shellAliases = {
    fresh = "fresh --config /home/crow/Nix/modules/home/cli/fresh/config.json";
  };
}
