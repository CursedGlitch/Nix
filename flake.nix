{
  description = "Cursed OS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hermes-agent = {
      url = "github:NousResearch/hermes-agent";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }: 
    let
      mkSystem = { hostname, username, isLaptop ? false, system = "x86_64-linux" }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/${hostname}/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit inputs isLaptop; };
              home-manager.users = {
                "${username}" = import ./hosts/${hostname}/home.nix;
              };
            }
          ];
        };
    in {
      nixosConfigurations = {
        desktop = mkSystem { hostname = "desktop"; username = "crow"; isLaptop = false; };
        crowy = mkSystem { hostname = "laptop"; username = "crowy"; isLaptop = true; system = "x86_64-linux"; };
      };
    };
}
