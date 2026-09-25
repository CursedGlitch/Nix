{ config, pkgs, ... }:
# ========================================================================================================
# █▀▄█ ▀█▀ ▓░█      █▀▄ ▀█▀ █▀▀ █ █
# █  ▓  ▓░ ▄▀▄      █ ▓  ▓░ ▀▀▓ ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀  ▀▀▀ ▀▀▀ ▀ ▀ 
# ========================================================================================================
{
  # Support additional file systems 
  boot.supportedFilesystems = [ "ntfs" "exfat" ];

  # Games
  fileSystems."/mnt/games" = {
    device = "/dev/disk/by-uuid/DCD8E915D8E8EEA8";
    fsType = "ntfs3";
    options = [ "nofail" "uid=1000" "gid=100" "rw" "force" "iocharset=utf8" ];
  };
  
  # Windows
  fileSystems."/mnt/windows" = {
    device = "/dev/disk/by-uuid/D0AA3CAEAA3C92C8";
    fsType = "ntfs-3g";
    options = [ "nofail" "uid=1000" "gid=100" "rw" ];
  };  
  
  fileSystems."/mnt/windows-extra" = {
    device = "/dev/disk/by-uuid/2E40BA8840BA5675";
    fsType = "ntfs-3g";
    options = [ "nofail" "uid=1000" "gid=100" "rw" ];
  };
}
