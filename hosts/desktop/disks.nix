{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█      █▀▄ ▀█▀ █▀▀ █ █
# █  ▓  ▓░ ▄▀▄      █ ▓  ▓░ ▀▀▓ ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀      ▀▀  ▀▀▀ ▀▀▀ ▀ ▀ 
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Support additional file systems ──
  boot.supportedFilesystems = [ "ntfs" "exfat" ];

  # ── Disks ──
  # Games
  fileSystems."/mnt/games" = {
    device = "/dev/disk/by-uuid/DCD8E915D8E8EEA8";
    fsType = "ntfs-3g";
    options = [
      "nofail" 
      "uid=1000" 
      "gid=100" 
      "rw" 
      "exec"          
      "dmask=000"     
      "fmask=000"     
      "windows_names" 
      "force" 
    ];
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

  systemd.tmpfiles.rules = [
    "L+ /home/crow/Games - - - - /mnt/games"
    "d /home/crow/steam-compatdata 0755 crow users -"
    "L+ /mnt/games/SteamLibrary/steamapps/compatdata - - - - /home/crow/steam-compatdata"
  ];
}
