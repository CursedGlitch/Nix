{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.hermes-agent.nixosModules.default
  ];

  services.hermes-agent = {
    enable = true;
    settings = {
      model.default = "anthropic/claude-sonnet-4";
    };
    addToSystemPackages = true;
  };
}
