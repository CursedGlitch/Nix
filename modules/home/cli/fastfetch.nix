{ config, pkgs, ... }:

{
  programs.fastfetch = {
    enable = true;
    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
      
      logo = {
        type = "kitty";
        source = "/home/crow/Pictures/a.png";
        height = 8;
        width = 16;
        padding = {
          top = 1;
          left = 1;
          right = 1;
        };
      };

      modules = [
        {
          type = "title";
          format = "C̶u̶r̶s̶e̶d̶G̶l̶i̶t̶c̶h̶";
        }
        {
          type = "custom";
          format = "────────────────────────────────────────────────────────";
        }
        {
          type = "os";
          key = " 󰣇 OS";
          format = "NixOS";
        }
        {
          type = "kernel";
          key = " 󰌽 Kernel";
          format = "Linux";
        }
        {
          type = "wm";
          key = " 󱂬 WM";
          format = "Hyprland (Wayland)";
        }
        {
          type = "packages";
          key = " 󰏖 Packages";
        }
        {
          type = "custom";
          format = "────────────────────────────────────────────────────────";
        }
        {
          type = "cpu";
          key = " 󰻠 CPU";
          format = "AMD Ryzen 7 5700X";
        }
        {
          type = "gpu";
          key = " 󰢮 GPU";
          format = "NVIDIA GeForce RTX 3060";
        }
        {
          type = "memory";
          key = " 󰍛 Memory";
        }
        {
          type = "swap";
          key = " 󰓡 Swap";
        }
        {
          type = "disk";
          key = " 󰋊 Disk";
        }
        {
          type = "custom";
          format = "────────────────────────────────────────────────────────";
        }
        {
          type = "uptime";
          key = " 󰅐 Uptime";
        }
        {
          type = "terminal";
          key = " 󰆍 Terminal";
          format = "kitty";
        }
        {
          type = "custom";
          format = "────────────────────────────────────────────────────────";
        }
        {
          type = "colors";
          symbol = "circle";
          block = {
            width = 3;
            height = 1;
          };
        }
      ];
    };
  };
}
