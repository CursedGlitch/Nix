{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────
# █▀█ ▀█▀ █▀▀      █▀▀ ▓ ▓ █▀▄█ █▀▀
# ▓▀▄  ▓░ ▓░       ▀▀▓ ▀█▀ █  ▓ ▓░ 
# ▀ ▀  ▀  ▀▀▀      ▀▀▀  ▀  ▀  ▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────
{
  systemd.services.rtc-sync = {
    description = "Sincronizar el RTC con el reloj del sistema";
    unitConfig.ConditionPathExists = "/dev/rtc";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.writeShellScript "rtc-sync" ''
        set -eu
        i=0
        while [ ! -e /run/systemd/timesync/synchronized ] && [ "$i" -lt 150 ]; do
          ${pkgs.coreutils}/bin/sleep 2
          i=$((i + 1))
        done
        if [ -e /run/systemd/timesync/synchronized ]; then
          ${pkgs.util-linux}/bin/hwclock --systohc --utc --noadjfile
        else
          echo "Reloj del sistema sin sincronizar por NTP; RTC sin cambios." >&2
        fi
      ''}";
    };
  };
  systemd.timers.rtc-sync = {
    description = "Actualizar el RTC tras el arranque y cada hora";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      Unit = "rtc-sync.service";
      OnBootSec = "30s";
      OnUnitActiveSec = "1h";
    };
  };
}
