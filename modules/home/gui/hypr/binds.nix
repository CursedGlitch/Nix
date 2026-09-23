{ config, pkgs, ... }:
# ========================================================================================================
# █ █ ▓ ▓ █▀█ █▀█ █   █▀█ █▀▄█ █▀▄      █▀▓ ▀█▀ █▀▄█ █▀▄ █▀▀
# █▀▓ ▀█▀ ▓▀  ▓▀▄ ▓░  █▀▓ █  ▓ █ ▓      ▓▀▄  ▓░ █  ▓ █ ▓ ▀▀▓
# ▀ ▀  ▀  ▀   ▀ ▀ ▀▀▀ ▀ ▀ ▀  ▀ ▀▀       ▀▀  ▀▀▀ ▀  ▀ ▀▀  ▀▀▀
# ========================================================================================================
{
  wayland.windowManager.hyprland.settings = {
    "$mainMod" = "SUPER";

    workspace = [
      "1, persistent:true"
      "2, persistent:true"
      "3, persistent:true"
      "4, persistent:true"
      "5, persistent:true"
    ];

    bind = [
      # ==========================================
      # APPLICATIONS AND LAUNCHERS
      # ==========================================
      "$mainMod, T, exec, kitty"
      "$mainMod, E, exec, thunar"
      "$mainMod, Z, exec, zen"
      "$mainMod, SPACE, exec, rofi -show drun"

      # ==========================================
      # SYSTEM CONTROL & UTILITIES
      # ==========================================
      "$mainMod, Q, killactive"
      "$mainMod SHIFT, Q, exit"
      "$mainMod, V, togglefloating"
      "$mainMod, F, fullscreen, 0"
      "$mainMod, M, fullscreen, 1"
      "$mainMod, W, exec, $HOME/Nix/modules/home/scripts/wallpaper.sh"
      "$mainMod SHIFT, H, exec, pkill -USR1 waybar"
      "$mainMod, L, exec, hyprlock"
      
      # Screenshots
      "$mainMod, C, exec, if hyprctl clients | grep -q 'cliphist-popup'; then hyprctl dispatch closewindow class:cliphist-popup; else kitty --class cliphist-popup sh -c 'win_id=\$(hyprctl activewindow -j | jq -r \".address\"); if cliphist list | fzf | cliphist decode | wl-copy; then :; fi; hyprctl dispatch closewindow address:\$win_id'; fi"
      "$mainMod, J, exec, grim -g \"\$(slurp)\" - | wl-copy"
      "$mainMod SHIFT, J, exec, grim ~/Imágenes/captura_\$(date +'%Y-%m-%d_%H-%M-%S').png"

      # ==========================================
      # NAVIGATION AND LAYOUT
      # ==========================================
      # Move between columns (left/right)
      "$mainMod, left, layoutmsg, focus l"
      "$mainMod, right, layoutmsg, focus r"

      # Swap column positions
      "$mainMod SHIFT, left, layoutmsg, swapcol l"
      "$mainMod SHIFT, right, layoutmsg, swapcol r"

      # Navigate and isolate windows within the current column 
      "$mainMod, up, movefocus, u"
      "$mainMod, down, movefocus, d"
      "$mainMod, P, layoutmsg, promote"

      # ==========================================
      # WORKSPACES 
      # ==========================================
      # Switch workspace with numbers 
      "$mainMod, 1, workspace, 1"
      "$mainMod, 2, workspace, 2"
      "$mainMod, 3, workspace, 3"
      "$mainMod, 4, workspace, 4"
      "$mainMod, 5, workspace, 5"

      # Move window to workspace with numbers 
      "$mainMod SHIFT, 1, movetoworkspace, 1"
      "$mainMod SHIFT, 2, movetoworkspace, 2"
      "$mainMod SHIFT, 3, movetoworkspace, 3"
      "$mainMod SHIFT, 4, movetoworkspace, 4"
      "$mainMod SHIFT, 5, movetoworkspace, 5"

      # Special workspace 
      "$mainMod, S, togglespecialworkspace, magic"
      "$mainMod SHIFT, S, movetoworkspace, special:magic"
    ];

    # ==========================================
    # MOUSE CONTROLS
    # ==========================================
    bindm = [
      "$mainMod, mouse:272, movewindow"
      "$mainMod, mouse:273, resizewindow"
    ];

    # ==========================================
    # MULTIMEDIA AND BRIGHTNESS KEYS 
    # ==========================================
    bindel = [
      ", F3, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
      ", F4, exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
      ", F6, exec, brightnessctl -e4 -n2 set 5%-"
      ", F7, exec, brightnessctl -e4 -n2 set 5%+"
    ];

    # ==========================================
    # MULTIMEDIA KEYS 
    # ==========================================
    bindl = [
      ", F2, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
      ", F8, exec, playerctl previous"
      ", F9, exec, playerctl next"
      ", F10, exec, playerctl play-pause"
      ", XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
    ];
  };
}
