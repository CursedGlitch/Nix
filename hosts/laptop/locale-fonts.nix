{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █   █▀█ █▀▀ █▀█ █   █▀▀    █▀▀ █▀█ █▀▄█ ▀█▀ █▀▀
# █  ▓  ▓░ ▄▀▄    ▓░  █ ▓ ▓░  █▀▓ ▓░  ▓▀     ▓▀  █ ▓ █  ▓  ▓░ ▀▀▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀    ▀   ▀▀▀ ▀  ▀  ▀  ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Timezone ──
  time.timeZone = "America/Caracas";
  time.hardwareClockInLocalTime = false;
  
  # ── System locale ──
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS        = "es_VE.UTF-8"; # Address formats
    LC_IDENTIFICATION = "es_VE.UTF-8"; # Metadata identification
    LC_MEASUREMENT    = "es_VE.UTF-8"; # Measurement units         
    LC_MONETARY       = "en_US.UTF-8"; # Currency formatting 
    LC_NAME           = "es_VE.UTF-8"; # Personal name formatting
    LC_NUMERIC        = "en_US.UTF-8"; # Setting for number formatting                      
    LC_PAPER          = "es_VE.UTF-8"; # Default paper size (Letter/A4)
    LC_TELEPHONE      = "es_VE.UTF-8"; # Telephone number formats
    LC_TIME           = "es_VE.UTF-8"; # Date and time formats
  };

  # ── Keyboard ──
  services.xserver.xkb = {
    layout = "us";
    variant = "";
    model = "pc105";
  };
  # Keyd
  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ];
        settings = {
          main = {
            kpenter = "enter";
          };
        };
      };
    };
  };
 
  # ── Fonts ──
  fonts.packages = with pkgs; [
    corefonts
    nerd-fonts.hack
    nerd-fonts.jetbrains-mono
  ];
}
