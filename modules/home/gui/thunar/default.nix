{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      ▀█▀ █ █ █ █ █▀▄█ █▀█ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓       ▓░ █▀▓ █ ▓ █  ▓ █▀▓ ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀       ▀  ▀ ▀ ▀▀▀ ▀  ▀ ▀ ▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  home.packages = with pkgs; [
    thunar                       # File Manager
    thunar-volman                # Volume manager 
    thunar-archive-plugin        # Archive integration 
    thunar-media-tags-plugin     # Media tags viewer 
    thunar-vcs-plugin            # Version control 
    ristretto                    # Image viewer
    file-roller                  # Archive manager 
    ffmpegthumbnailer            # Video thumbnail generator
    webp-pixbuf-loader           # WebP image support 
    perlPackages.ImageExifTool   # Metadata management
  ];
}
