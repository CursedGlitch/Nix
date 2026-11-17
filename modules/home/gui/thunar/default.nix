{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      ▀█▀ █ █ █ █ █▀▄█ █▀█ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓       ▓░ █▀▓ █ ▓ █  ▓ █▀▓ ▓▀▄
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀       ▀  ▀ ▀ ▀▀▀ ▀  ▀ ▀ ▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  home.packages = with pkgs; [
    (thunar.override {
      thunarPlugins = [
        thunar-archive-plugin                                             
        thunar-media-tags-plugin                           
        thunar-vcs-plugin                      
      ];
    })  

    thunar-volman                # Volume manager                  
    ristretto                    # Image viewer
    file-roller                  # Archive manager 
    ffmpegthumbnailer            # Video thumbnail generator
    webp-pixbuf-loader           # WebP image support 
    perlPackages.ImageExifTool   # Metadata management         
  ];
}
