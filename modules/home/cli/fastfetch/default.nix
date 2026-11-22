{ lib, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ █▀█ █▀▀ ▀█▀ █▀▀ █▀▀ ▀█▀ █▀▀ █ █
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▓▀  █▀▓ ▀▀▓  ▓░ ▓▀  ▓▀   ▓░ ▓░  █▀▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀   ▀ ▀ ▀▀▀  ▀  ▀   ▀▀▀  ▀  ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────

let
  settings = lib.importJSON ./config.json;

  isCustom = m: builtins.isAttrs m && (m.type or "") == "custom" && m ? format;
  isHeader = m: isCustom m && lib.hasPrefix "┌" m.format;
  isBottom = m: isCustom m && lib.hasPrefix "└" m.format;
  isGpu = m: builtins.isAttrs m && (m.type or "") == "gpu";
  isColors = m: builtins.isAttrs m && (m.type or "") == "colors";

  shortGpu = m: if isGpu m then m // { format = "{name}"; } else m;

  header =
    m:
    if lib.hasInfix "Hardware" m.format then
      m
      // {
        format = "── Hardware ──";
        outputColor = "green";
      }
    else if lib.hasInfix "Software" m.format then
      m
      // {
        format = "── Software ──";
        outputColor = "yellow";
      }
    else if lib.hasInfix "Session" m.format then
      m
      // {
        format = "── Session ──";
        outputColor = "blue";
      }
    else
      m;

  medium = settings // {
    logo = settings.logo // {
      padding = settings.logo.padding // {
        top = 0;
        left = 0;
      };
    };
    display = settings.display // {
      key = {
        width = 6;
      };
    };
    modules = map shortGpu (
      builtins.filter (m: m != "break" && !(isBottom m) && !(isColors m)) (
        map (m: if isHeader m then header m else m) settings.modules
      )
    );
  };

  narrow = settings // {
    logo = settings.logo // {
      type = "none";
    };
    display = settings.display // {
      key = {
        width = 5;
      };
    };
    modules = map shortGpu (
      builtins.filter (m: m != "break" && !(isHeader m) && !(isBottom m)) settings.modules
    );
  };
in
{
  programs.fastfetch = {
    enable = true;
    settings = settings;
  };

  xdg.configFile = {
    "fastfetch/logo.txt".source = ./logo.txt;
    "fastfetch/config-medium.json".text = builtins.toJSON medium;
    "fastfetch/config-narrow.json".text = builtins.toJSON narrow;
  };
}
