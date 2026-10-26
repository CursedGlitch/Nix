# =============================================================================
# █▀▀ █ █ █▀█ █▀▀ █▀▀ █▀▄      █▀█ █▀▀      █▀▀ █   █▀█ █ █ █▀▀ █▀▀
# ▓░  █ ▓ ▓▀▄ ▀▀▓ ▓▀  █ ▓      █ ▓ ▀▀▓      ▓▀  ▓░  █▀▓ ▓▀▄ ▓▀  ▀▀▓
# ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀       ▀▀▀ ▀▀▀      ▀   ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀
# =============================================================================
{
  description = "Cursed OS — NixOS Flakes";

  # Nix Config
  nixConfig = {
    extra-experimental-features = [ "nix-command" "flakes" ];
    extra-substituters = [ "https://cache.nixos.org" ];
    extra-trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
  };

  # Inputs
  inputs = {

    # Nix
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # Home-Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Hardware profiles 
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Browsers
    # Zen
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    #Helium
    helium-browser = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Games
    # Eden
    eden = {
      url = "github:Daaboulex/eden-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Minecraft
    bedrock-on-linux = {
      url = "github:Wyze3306/BedrockOnLinux";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # System
    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # OpenLogi
    openlogi = {
      url = "github:AprilNEA/OpenLogi?dir=packaging";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Outputs
  outputs = inputs@{ self, ... }: {
    nixosConfigurations = {

# =============================================================================
# PC
# =============================================================================
      # Main desktop system configuration
      crow = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          # Path to the specific host's system
          ./hosts/desktop/configuration.nix
          # Hardware profiles
          inputs.nixos-hardware.nixosModules.common-cpu-amd
          inputs.nixos-hardware.nixosModules.common-cpu-amd-pstate
          # OpenLogi
          inputs.openlogi.nixosModules.default
          # Integrate Home Manager
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.crow = import ./hosts/desktop/home.nix;
          }
        ];
      };
# =============================================================================
# Laptop
# =============================================================================
      # Main desktop system configuration
      crowy = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          # Path to the specific host's system
          ./hosts/laptop/configuration.nix
          # Hardware profiles
          inputs.nixos-hardware.nixosModules.common-cpu-intel
          inputs.nixos-hardware.nixosModules.common-pc-ssd
          # Integrate Home-Manager into the system build.
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.crowy = import ./hosts/laptop/home.nix;
          }
        ];
      };
# =============================================================================
# Server
# =============================================================================
      # Futuro Homelab
      # server = inputs.nixpkgs.lib.nixosSystem {
      #   specialArgs = { inherit inputs; };
      #   modules = [
      #     ./hosts/homelab/configuration.nix
      #   ];
      # };
    };
  };
}
