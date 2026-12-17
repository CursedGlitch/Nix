{ pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▄█ ▀█▀ ▓░█    █▀▄ ▀█▀ █▀▀ █ █
# █  ▓  ▓░ ▄▀▄    █ ▓  ▓░ ▀▀▓ ▓▀▄
# ▀  ▀ ▀▀▀ ▀ ▀    ▀▀  ▀▀▀ ▀▀▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  gamesUuid = "DCD8E915D8E8EEA8";
  gamesDevice = "/dev/disk/by-uuid/${gamesUuid}";
in

{
  # ── Support additional file systems ──
  boot.supportedFilesystems = [ "ntfs" "exfat" ];

  # ── Disks ──
  # Games
  fileSystems."/mnt/games" = {
    device = gamesDevice;
    fsType = "ntfs-3g";
    options = [ "nofail" "uid=1000" "gid=100" "rw" "exec" "dmask=000" "fmask=000" "x-systemd.device-timeout=10s" ];
  };

  # Windows
  fileSystems."/mnt/windows" = {
    device = "/dev/disk/by-uuid/D0AA3CAEAA3C92C8";
    fsType = "ntfs-3g";
    options = [ "nofail" "uid=1000" "gid=100" "rw" "umask=022" "x-systemd.device-timeout=10s" ];
  };

  # ── Clean flag ──
  systemd.services."ntfsfix-games" = {
    description = "Limpiar flag sucio NTFS del disco Games";
    wantedBy = [ "mnt-games.mount" ];
    before = [ "mnt-games.mount" ];
    requires = [ "dev-disk-by\\x2duuid-${gamesUuid}.device" ];
    after = [ "dev-disk-by\\x2duuid-${gamesUuid}.device" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.ntfs3g}/bin/ntfsfix -d ${gamesDevice}";
    };
  };

  # ── Steam links ──
  systemd.services."games-links" = {
    description = "Enlazar compatdata de Steam fuera del NTFS";
    wantedBy = [ "multi-user.target" ];
    wants = [ "mnt-games.mount" ];
    after = [ "mnt-games.mount" ];
    unitConfig.ConditionPathIsMountPoint = "/mnt/games";
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      install -d -o crow -g users /home/crow/steam-compatdata
      install -d /mnt/games/SteamLibrary/steamapps
      ln -sfn /home/crow/steam-compatdata /mnt/games/SteamLibrary/steamapps/compatdata
    '';
  };

  systemd.tmpfiles.rules = [ "L+ /home/crow/Games - - - - /mnt/games" "d /home/crow/steam-compatdata 0755 crow users -" ];
}
