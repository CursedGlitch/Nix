{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █ █ █▀█ █▀█ █▀▄ █   █ █▀█ █▀█ █▀▀    █▀▓ █   █ █ █▀▀ ▀█▀ █▀█ █▀█ ▀█▀ █ █
# █  ▓  ▓░ ▄▀▄    █▀▓ █▀▓ ▓▀▄ █ ▓ █ █ ▓ █▀▓ ▓▀▄ ▓▀     ▓▀▄ ▓░  █ ▓ ▓▀   ▓░ █ ▓ █ ▓  ▓░ █▀▓
# ▀  ▀ ▀▀▀ ▀ ▀    ▀ ▀ ▀ ▀ ▀ ▀ ▀▀  ▀▀▀▀▀ ▀ ▀ ▀ ▀ ▀▀▀    ▀▀  ▀▀▀ ▀▀▀ ▀▀▀  ▀  ▀▀▀ ▀▀▀  ▀  ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Codec
  services.pipewire.wireplumber.extraConfig."51-bluez-quality" = {
    "monitor.bluez.properties" = {
      "bluez5.enable-sbc-xq" = true;
      "bluez5.codecs" = [ "sbc" "sbc_xq" ];
      "bluez5.enable-hw-volume" = true;
      "bluez5.enable-msbc" = true;
    };
  };
}
