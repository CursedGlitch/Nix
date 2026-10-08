{
  # ========================================================================================================
  # █▀▀ █   █▀█ █ █ █▀▀ █▀▀
  # ▓▀  ▓░  █▀▓ ▓▀▄ ▓▀  ▀▀▓
  # ▀   ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀
  # ========================================================================================================
  description = "Cursed OS";

  # External dependencies and packages
  inputs = {

    # Nix
    # Nixpkgs Unstable branch
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # Home-Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Browsers
    # Zen 
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Helium
    helium-browser = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Hermes agent
    hermes-agent = {
      url = "github:NousResearch/hermes-agent";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Eden
    eden = {
      url = "github:Daaboulex/eden-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
   
    # OpenLogi
    openlogi = {
      url = "github:AprilNEA/OpenLogi";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # ==========================
  # OUTPUTS
  # ==========================
  outputs = inputs@{ self, ... }: {
    nixosConfigurations = {
      # Main desktop system configuration
      crow = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          # Path to the specific host's system
          ./hosts/desktop/configuration.nix

          # OpenLogi
          inputs.openlogi.nixosModules.default

          # Integrate Home Manager
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            # Path to the specific host's home-manager user configuration
            home-manager.users.crow = import ./hosts/desktop/home.nix;
          }
        ];
      };

      # Configuración de tu futuro Homelab 
      # server = inputs.nixpkgs.lib.nixosSystem {
      #   system = "x86_64-linux";
      #   specialArgs = { inherit inputs; };
      #   modules = [
      #     ./hosts/homelab/configuration.nix
      #   ];
      # };
    };
  };
}
