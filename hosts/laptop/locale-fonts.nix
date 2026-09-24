{ config, pkgs, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █   █▀█ █▀▀ █▀█ █   █▀▀      █▀▀ █▀█ █▀▄█ ▀█▀ █▀▀
# █  ▓  ▓░ ▄▀▄      ▓░  █ ▓ ▓░  █▀▓ ▓░  ▓▀       ▓▀  █ ▓ █  ▓  ▓░ ▀▀▓
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀      ▀   ▀▀▀ ▀  ▀  ▀  ▀▀▀
# ========================================================================================================
{
  # Set the system timezone
  time.timeZone = "America/Caracas";
  time.hardwareClockInLocalTime = false;
  # Clock synchronization
  services.timesyncd.enable = true;

  # System locale
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS        = "es_VE.UTF-8";
    LC_IDENTIFICATION = "es_VE.UTF-8";
    LC_MEASUREMENT    = "es_VE.UTF-8";
    LC_MONETARY       = "en_US.UTF-8";  
    LC_NAME           = "es_VE.UTF-8";
    LC_NUMERIC        = "en_US.UTF-8";  
    LC_PAPER          = "es_VE.UTF-8";
    LC_TELEPHONE      = "es_VE.UTF-8";
    LC_TIME           = "es_VE.UTF-8";
  };

  # Configure X11 keyboard layout, variant, and model
  services.xserver.xkb = {
    layout = "us";
    variant = "intl";
    model = "pc105";
  };
 
  # Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.hack
    nerd-fonts.jetbrains-mono
  ];
}
