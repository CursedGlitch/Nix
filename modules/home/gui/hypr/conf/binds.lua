-- ───────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀▓ ▀█▀ █▀▄█ █▀▄ █▀▀
-- ▓▀▄  ▓░ █  ▓ █ ▓ ▀▀▓
-- ▀▀  ▀▀▀ ▀  ▀ ▀▀  ▀▀▀
-- ───────────────────────────────────────────────────────────────────────────────────────────────────

local vars = require("conf.vars")
local mainMod = "SUPER"

-- ── Terminal ──
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("ghostty"))

-- ── Apps ──
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("thunar"))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("rofi -show drun"))

-- ── Browsers ──
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("zen"))

-- ── Dock ──
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("qs -c dock ipc call dock toggle"))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("pkill -f '^(/[^ ]*/)?quickshell( .*)? -c dock( |$)'"))

-- ── Window Management ──
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
-- Layout & Navigation
hl.bind(mainMod .. " + left", hl.dsp.layout("focus l"))
hl.bind(mainMod .. " + right", hl.dsp.layout("focus r"))
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + P", hl.dsp.layout("promote"))
-- Mouse Controls
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- ── WorkSpaces ──
for i = 1, 6 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- ── System & Power ──
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("wlogout"))

-- ── Custom Scripts ──
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(vars.scripts .. "/wallpaper.sh"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd("pkill -USR1 waybar"))

-- ── Screenshots & Clipboard ──
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(string.format([[
  if hyprctl clients | grep -q 'cliphist-popup'; then hyprctl dispatch 'hl.dsp.window.close({ window = "class:cliphist-popup" })'; else kitty --class cliphist-popup %s/cliphist-picker.sh; fi
]], vars.scripts)))
hl.bind(mainMod .. " + J", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy"))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.exec_cmd("grim ~/Pictures/captura_$(date +'%Y-%m-%d_%H-%M-%S').png"))

-- ── Hardware Keys ──
-- Volume
hl.bind("F1", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("F2", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true, locked = true })
hl.bind("F3", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })
-- Microphone
hl.bind("F4", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
-- Volume Wheel
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true, locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
-- Brightness
hl.bind("F5", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeating = true, locked = true })
hl.bind("F6", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeating = true, locked = true })
-- Media
hl.bind("F8", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("F9", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("F10", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
