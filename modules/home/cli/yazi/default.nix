{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      ▓ ▓ █▀█ ▀▀█ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▀█▀ █▀▓ ▓▀▀  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀       ▀  ▀ ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  programs.yazi = {
    enable = true;
    enableFishIntegration = true;

    # ── External tools ──
    extraPackages = with pkgs; [
      ffmpeg          # Media
      imagemagick     # avif/heic/jxl preview
      jq              # JSON preview
      p7zip           # Compresser preview
      poppler-utils   # PDF preview 
      resvg           # SVG preview
    ];

    # ── Plugins ──
    plugins = {
      full-border = {
        package = pkgs.yaziPlugins.full-border;
        setup = true;
      };
      smart-enter = {
        package = pkgs.yaziPlugins.smart-enter;
        setup = true;
        settings.open_multi = true;
      };
      smart-paste = pkgs.yaziPlugins.smart-paste;
      chmod = pkgs.yaziPlugins.chmod;
    };

    # ── Keymaps ──
    keymap.mgr.prepend_keymap = [
      { on = "l"; run = "plugin smart-enter"; desc = "In"; }
      { on = "p"; run = "plugin smart-paste"; desc = "Paste"; }
      { on = [ "c" "m" ]; run = "plugin chmod"; desc = "Change p"; }
    ];

    # ── Config ──
    theme = import ./theme.nix;
    settings = import ./yazi.nix;
  };
}
