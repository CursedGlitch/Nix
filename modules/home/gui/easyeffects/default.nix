{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▀ █▀█ █▀▀ ▓ ▓ █▀▀ █▀▀ █▀▀ █▀▀ █▀▀ ▀█▀ █▀▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓▀  █▀▓ ▀▀▓ ▀█▀ ▓▀  ▓▀  ▓▀  ▓▀  ▓░   ▓░ ▀▀▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀ ▀ ▀ ▀▀▀  ▀  ▀▀▀ ▀   ▀   ▀▀▀ ▀▀▀  ▀  ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # Autoload Device Presets
  xdg.dataFile = {
    "easyeffects/output/G733.json" = {
      source = ./G733.json;
      force = true;
    };
    "easyeffects/output/G560.json" = {
      source = ./G560.json;
      force = true;
    };
    "easyeffects/output/M30x.json" = {
      source = ./M30x.json;
      force = true;
    };
    "easyeffects/output/M30.json" = {
      source = ./M30.json;
      force = true;
    };
    "easyeffects/autoload/output/alsa_output.usb-Logitech_G733_Gaming_Headset-00.analog-stereo:Analog Output.json" =
      {
        source = ./autoload-G733.json;
        force = true;
      };
    "easyeffects/autoload/output/bluez_output.10_94_97_00_BA_A3.1:Speaker.json" = {
      source = ./autoload-G560-bt.json;
      force = true;
    };
    "easyeffects/autoload/output/alsa_output.usb-Logitech_G560_Gaming_Speaker-00.analog-stereo:Analog Output.json" =
      {
        source = ./autoload-G560-usb.json;
        force = true;
      };
    "easyeffects/autoload/output/alsa_output.pci-0000_0c_00.4.analog-stereo:Headphones.json" = {
      source = ./autoload-M30x.json;
      force = true;
    };
  };
}
