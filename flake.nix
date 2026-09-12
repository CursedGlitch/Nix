{
  description = "Cursed OS";

  # External dependencies and packages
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

  # ==========================
  # OUTPUTS
  # ==========================
  outputs = inputs@{ self, nixpkgs, home-manager, ... }: 
    let
      # Helper function 
      mkSystem = { hostname, isLaptop ? false, system ? "x86_64-linux" }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            # Path to the specific host's system
            ./hosts/${hostname}/configuration.nix

            # Integrate Home Manager
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit inputs isLaptop; };
              # Path to the specific host's home-manager user configuration
              home-manager.users.crow = import ./hosts/${hostname}/home.nix;
              home-manager.users.crowy = import ./hosts/${hostname}/home.nix;
            }
          ];
        };
    in {
      nixosConfigurations = {
        # Desktop configuration 
        crow = mkSystem { hostname = "desktop"; isLaptop = false; };
        # Laptop configuration 
        crowy = mkSystem { hostname = "laptop"; isLaptop = true; system = "x86_64"; };
      };
    };
}
