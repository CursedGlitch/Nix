{ config, lib, pkgs, ... }:

{
  home.sessionVariables = {
    HERMES_HOME = "${config.home.homeDirectory}/.Project";
    OPENROUTER_API_KEY = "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";
  };
}
