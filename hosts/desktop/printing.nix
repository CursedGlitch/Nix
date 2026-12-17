{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█      █▀█ █▀█ ▀█▀ █▀▄█ ▀█▀ ▀█▀ █▀▄█ █▀▀
# █  ▓  ▓░ ▄▀▄      ▓▀  ▓▀▄  ▓░ █  ▓  ▓░  ▓░ █  ▓ ▓░█
# ▀  ▀ ▀▀▀ ▀ ▀      ▀   ▀ ▀ ▀▀▀ ▀  ▀  ▀  ▀▀▀ ▀  ▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Printing ──
  services.printing.enable = true;
  services.printing.browsed.enable = false;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    nssmdns6 = true;
    openFirewall = true;
  };
  hardware.printers = {
    ensureDefaultPrinter = "HP_Smart_Tank_580-590_series";
    ensurePrinters = [
      {
        name = "HP_Smart_Tank_580-590_series";
        location = "Home";
        deviceUri = "ipp://192.168.0.138:631/ipp/print?waitprinter=false&waitjob=false";
        model = "everywhere";
      }
    ];
  };
}
