#!/usr/bin/env bash
cava -p /home/crow/Nix/modules/home/gui/waybar/cava.config | stdbuf -oL sed -u 's/;/ /g; s/0/ /g; s/1/▂/g; s/2/▃/g; s/3/▄/g; s/4/▅/g; s/5/▆/g; s/6/▇/g; s/7/█/g'
