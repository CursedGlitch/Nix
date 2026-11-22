{ config, pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▀ █▀█ █   █▀▀ █ █ █▀█ █▀▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓░  █▀▓ ▓░  ▓░  █ ▓ ▓▀▄ ▓▀ 
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────

let
  icsDir = "${config.xdg.dataHome}/calcure";
  icsFile = "${icsDir}/google.ics";

  syncScript = pkgs.writeShellScript "calcure-google-sync" ''
    set -euo pipefail

    url="$(cat ${config.sops.secrets.google_calendar_ics.path})"
    install -d -m 700 ${icsDir}

    tmp="$(mktemp ${icsDir}/.google.XXXXXX)"
    trap 'rm -f "$tmp"' EXIT

    ${pkgs.curl}/bin/curl \
      --fail --silent --show-error --location \
      --retry 3 --retry-delay 5 --max-time 60 \
      --output "$tmp" "$url"

    mv -- "$tmp" ${icsFile}
  '';
in
{

  systemd.user.services.calcure-google = {
    Unit.Description = "Descarga el calendario de Google (.ics) para calcure";
    Service = {
      Type = "oneshot";
      ExecStart = syncScript;
    };
  };

  systemd.user.timers.calcure-google = {
    Unit.Description = "Refresca el calendario de Google cada 3 horas";
    Timer = {
      OnBootSec = "2min";
      OnUnitActiveSec = "3h";
      Persistent = true;
    };
    Install.WantedBy = [ "timers.target" ];
  };
}
