{ lib, pkgs, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █   █ █   █▀█ █▀▀ █▀█ █ █ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    █ █ ▓ ▓░  █ ▓ ▓░█ █ ▓ █ ▓  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀  ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  wlogout = pkgs.writeShellApplication {
    name = "wlogout";
    runtimeInputs = [ pkgs.jq ];
    text = ''
      cols=6
      vertical_pos=68

      dims="$(hyprctl monitors -j 2>/dev/null | jq -r '
        [.[] | select(.focused)][0] as $m
        | if $m == null then empty
          else
            (if ($m.transform % 2 == 1)
             then [$m.height, $m.width]
             else [$m.width, $m.height] end)
            | map((. / $m.scale) | round)
            | "\(.[0]) \(.[1])"
          end
      ' 2>/dev/null || true)"

      if [[ -n "$dims" ]]; then
        read -r width height <<< "$dims"

        # Botones al 11% del alto, sin superar el 90% del ancho.
        tile=$((height * 11 / 100))
        gap=$((tile / 6))
        max_tile=$(((width * 90 / 100) * 6 / 41))
        if ((tile > max_tile)); then
          tile=$max_tile
          gap=$((tile / 6))
        fi

        block_width=$((cols * tile + (cols - 1) * gap))
        block_height=$tile
        if ((width >= block_width && height >= block_height)); then
          center_y=$((height * vertical_pos / 100))
          margin_left=$(((width - block_width) / 2))
          margin_right=$((width - block_width - margin_left))
          margin_top=$((center_y - block_height / 2))
          if ((margin_top < 0)); then
            margin_top=0
          fi
          margin_bottom=$((height - block_height - margin_top))
          exec ${pkgs.wlogout}/bin/wlogout \
            -b "$cols" -c "$gap" -r 0 \
            -L "$margin_left" -R "$margin_right" \
            -T "$margin_top" -B "$margin_bottom" "$@"
        fi
      fi

      exec ${pkgs.wlogout}/bin/wlogout "$@"
    '';
  };
in
{
  programs.wlogout = {
    enable = true;
    package = wlogout;

    layout = [
      {
        label = "lock";
        action = "hyprlock";
        text = "";
        keybind = "l";
      }
      {
        label = "logout";
        action = "loginctl terminate-session \"\"";
        text = "";
        keybind = "e";
      }
      {
        label = "shutdown";
        action = "systemctl poweroff";
        text = "";
        keybind = "s";
      }
      {
        label = "reboot";
        action = "systemctl reboot";
        text = "";
        keybind = "r";
      }
      {
        label = "suspend";
        action = "hyprlock & sleep 1; systemctl suspend";
        text = "";
        keybind = "u";
      }
      {
        label = "hibernate";
        action = "systemctl hibernate";
        text = "";
        keybind = "h";
      }
    ];

    # ── Modules ──
    style = import ./style.nix {
      inherit lib;
      imgs = ./imgs;
    };
  };
}
