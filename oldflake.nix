{
  # ==========================
  # FLAKES
  # ==========================
  description = "Cursed OS";

  # External dependencies and packages
  inputs = {
    # Nixpkgs Unstable branch
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # Home-Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Zen browser
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Helium browser
    helium-browser = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Hermes
    # Hermes agent
    hermes-agent = {
      url = "github:NousResearch/hermes-agent";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    eden = {
    url = "github:Daaboulex/eden-nix";
    inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprfm = {
      url = "github:soyeb-jim285/hyprfm";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # ==========================
  # OUTPUTS
  # ==========================
  outputs = inputs@{ self, ... }: {
    nixosConfigurations = {
      # Main desktop system configuration
      crowy = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          # Path to the specific host's system
          ./hosts/desktop/configuration.nix

          # Integrate Home Manager
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            # Path to the specific host's home-manager user configuration
            home-manager.users.crowy = import ./hosts/desktop/home.nix;
          }
        ];
      };
    };
  };
}
