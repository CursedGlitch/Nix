# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █ █ █▀█ █▀▀ █▀▀ █▀▄    █▀█ █▀▀    █▀▀ █   █▀█ █ █ █▀▀ █▀▀
# ▓░  █ ▓ ▓▀▄ ▀▀▓ ▓▀  █ ▓    █ ▓ ▀▀▓    ▓▀  ▓░  █▀▓ ▓▀▄ ▓▀  ▀▀▓
# ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀     ▀▀▀ ▀▀▀    ▀   ▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  description = "Cursed OS — NixOS Flakes";

  # Nix Config
  nixConfig = {
    extra-experimental-features = [ "nix-command" "flakes" ];
    extra-substituters = [ "https://cache.nixos.org" ];
    extra-trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
  };

  # ── External dependencies and packages ──
  inputs = {

    # Nix
    nixpkgs.url = "github:NixOS/nixpkgs/a349d4b3ce421fa2a68b233bf13609665ebf0884";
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
    # Secrets
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Nix-index
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Agente
    hermes-agent = {
      url = "github:NousResearch/hermes-agent";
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
    # HyprFM
    hyprfm = {
      url = "github:soyeb-jim285/hyprfm";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Outputs
  outputs = inputs: {
    formatter.x86_64-linux = inputs.nixpkgs.legacyPackages.x86_64-linux.nixfmt-rfc-style;

    nixosConfigurations = {
      # ── PC ────────────────────────────────────────────────────────────────────────────────────────
      # Main system configuration
      crow = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          # Path to the specific host's system
          ./hosts/desktop/configuration.nix
          # Hardware profiles
          inputs.nixos-hardware.nixosModules.common-cpu-amd
          inputs.nixos-hardware.nixosModules.common-cpu-amd-pstate
          # Secrets management
          inputs.sops-nix.nixosModules.sops
          # Integrate Home-Manager
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.backupFileExtension = "hm-backup";
            home-manager.users.crow = import ./hosts/desktop/home.nix;
          }
        ];
      };
      # ── Laptop ────────────────────────────────────────────────────────────────────────────────────
      # Main system configuration
      crowy = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          # Path to the specific host's system
          ./hosts/laptop/configuration.nix
          # Hardware profiles
          inputs.nixos-hardware.nixosModules.common-cpu-amd-pstate
          inputs.nixos-hardware.nixosModules.common-pc-ssd
          # Secrets management
          inputs.sops-nix.nixosModules.sops
          # Integrate Home-Manager
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.backupFileExtension = "hm-backup";
            home-manager.users.crowy = import ./hosts/laptop/home.nix;
          }
        ];
      };
      # ── Server ────────────────────────────────────────────────────────────────────────────────────
      # Main system configuration
      # server = inputs.nixpkgs.lib.nixosSystem {
      #   specialArgs = { inherit inputs; };
      #   modules = [
      # Path to the specific host's system
      #     ./hosts/homelab/configuration.nix
      #   ];
      # };
    };
  };
}
