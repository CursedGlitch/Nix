{ pkgs, ... }:
# ========================================================================================================
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      ▀█▀ █ █ █ █ █▀▄█ █▀█ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓       ▓░ █▀▓ █ ▓ █  ▓ █▀▓ ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀       ▀  ▀ ▀ ▀▀▀ ▀  ▀ ▀ ▀ ▀ ▀
# ========================================================================================================
{
  home.packages = with pkgs; [
    thunar                    # File Manager
    thunar-volman             # Volume manager 
    thunar-archive-plugin     # Archive integration 
    thunar-media-tags-plugin  # Media tags viewer 
    thunar-vcs-plugin         # Version control 
    ristretto                 # Image viewer
    tumbler                   # Thumbnail service 
    file-roller               # Archive manager 
    ffmpegthumbnailer         # Video thumbnail generator
    webp-pixbuf-loader        # WebP image support 
    libgsf                    # Extensible I/O library for structured files
  ];
}
