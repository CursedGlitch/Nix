{ config, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █▀▄ █▀▄ █▀█▀█
# ▀▀▓ █ ▓ █ ▓ █   ▓
# ▀▀▀ ▀▀  ▀▀  ▀   ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  custom-sddm-astronaut = pkgs.sddm-astronaut.override {
    embeddedTheme = "astronaut";
  };
in

{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "sddm-astronaut-theme";
    extraPackages = [
      pkgs.kdePackages.qtmultimedia
      pkgs.kdePackages.qtsvg
      pkgs.kdePackages.qtdeclarative
    ];
  };

  environment.systemPackages = [ custom-sddm-astronaut ];
  services.displayManager.defaultSession = "hyprland";
}
