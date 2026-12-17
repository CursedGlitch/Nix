#!/usr/bin/env bash

set -uo pipefail

if [ "$(id -u)" -ne 0 ]; then
  exec sudo "$0" "$@"
fi

bold=$'\033[1m'; dim=$'\033[2m'; red=$'\033[31m'; grn=$'\033[32m'; ylw=$'\033[33m'; rst=$'\033[0m'
alerts=()

hr() { printf '%s\n' "${dim}────────────────────────────────────────────────────────────────────────${rst}"; }

smart() { smartctl "$@" 2>/dev/null; }

echo
echo "${bold}  Disk State${rst}  ${dim}$(date '+%Y-%m-%d %H:%M')${rst}"
hr

# ── Space ──
echo "${bold}Espacio${rst}"
df -hT -x tmpfs -x devtmpfs -x efivarfs 2>/dev/null | tail -n +2 | while read -r fs type size used avail usep mnt; do
  pct=${usep%\%}
  color=$grn
  if [ "${pct:-0}" -ge 90 ] 2>/dev/null; then color=$red; elif [ "${pct:-0}" -ge 80 ] 2>/dev/null; then color=$ylw; fi
  printf "  %-20s %-7s %6s %6s %6s  %s%4s%s  %s\n" "$fs" "$type" "$size" "$used" "$avail" "$color" "$usep" "$rst" "$mnt"
  if [ "${pct:-0}" -ge 85 ] 2>/dev/null; then echo "$mnt|$usep" >>/tmp/.disco-alerts.$$; fi
done
echo
# ── Salud SMART ──
echo "${bold}Health SMART${rst}"
for dev in /dev/nvme*n1 /dev/sd?; do
  [ -b "$dev" ] || continue
  name=$(basename "$dev")
  model=$(smart "$dev" -i | awk -F': +' '/Model Number|Device Model/{print $2; exit}' | sed 's/ *$//')
  out=$(smart "$dev" -H -A)
  health=$(awk -F': ' '/overall-health/{print $2}' <<<"$out")
  [ -z "$health" ] && health="N/D"
  color=$grn; [ "$health" != "PASSED" ] && { color=$red; alerts+=("SMART $name: $health"); }

  if grep -q "NVMe Log 0x02" <<<"$out"; then
    used=$(awk -F: '/Percentage Used/{gsub(/[^0-9]/,"",$2);print $2}' <<<"$out")
    temp=$(awk -F: '/^Temperature:/{gsub(/[^0-9]/,"",$2);print $2;exit}' <<<"$out")
    written=$(awk -F'[][]' '/Data Units Written/{print $2}' <<<"$out")
    errs=$(awk -F: '/Media and Data Integrity Errors/{gsub(/[^0-9]/,"",$2);print $2}' <<<"$out")
    [ "${errs:-0}" -gt 0 ] 2>/dev/null && alerts+=("$name: $errs errores de integridad")
    [ "${used:-0}" -ge 80 ] 2>/dev/null && alerts+=("$name: desgaste ${used}%")
    printf "  %-10s %-24s %s%-6s%s  desgaste %-3s  temp %-5s  escrito %-8s  errores %s\n" \
      "$name" "$model" "$color" "$health" "$rst" "${used}%" "${temp}°C" "${written:-?}" "${errs:-?}"
  else
    temp=$(awk '/Temperature_Celsius/{print $10}' <<<"$out")
    realloc=$(awk '/Reallocated_Sector_Ct/{print $10}' <<<"$out")
    hours=$(awk '/Power_On_Hours/{print $10}' <<<"$out")
    [ "${realloc:-0}" -gt 0 ] 2>/dev/null && alerts+=("$name: $realloc sectores reasignados")
    printf "  %-10s %-24s %s%-6s%s  temp %-5s  reasignados %-4s  horas %s\n" \
      "$name" "$model" "$color" "$health" "$rst" "${temp:-?}°C" "${realloc:-?}" "${hours:-?}"
  fi
done
echo
# ── btrfs ──
if command -v btrfs >/dev/null 2>&1 && btrfs filesystem show / >/dev/null 2>&1; then
  echo "${bold}btrfs (/)${rst}"
  stats=$(btrfs device stats / 2>/dev/null)
  if awk '{s+=$2} END{exit (s==0)?0:1}' <<<"$stats"; then
    echo "  device stats: ${grn}OK (0 errores)${rst}"
  else
    echo "  device stats: ${red}Error${rst}"
    echo "$stats" | sed 's/^/    /'
    alerts+=("btrfs: errors stats")
  fi
  scrub=$(btrfs scrub status / 2>/dev/null)
  status=$(awk -F': *' '/Status:/{print $2}' <<<"$scrub" | sed 's/ *$//')
  errsum=$(awk -F': *' '/Error summary:/{print $2}' <<<"$scrub" | sed 's/ *$//')
  echo "  scrub: ${status:-N/D}  ${dim}(${errsum:-sin datos})${rst}"
  [ -n "${errsum:-}" ] && [ "$errsum" != "no errors found" ] && alerts+=("btrfs scrub: $errsum")
  echo
fi
# ── Alertas ──
if [ -f /tmp/.disco-alerts.$$ ]; then
  while IFS='|' read -r mnt usep; do alerts+=("espacio $mnt al $usep"); done </tmp/.disco-alerts.$$
  rm -f /tmp/.disco-alerts.$$
fi

if [ ${#alerts[@]} -eq 0 ]; then
  echo "${grn}${bold}  ✓ Finito${rst}"
else
  echo "${ylw}${bold}  Alerts${rst}"
  for a in "${alerts[@]}"; do echo "  ${ylw}•${rst} $a"; done
fi
echo
