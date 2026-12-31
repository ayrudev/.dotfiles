local mainMod = "SUPER"

local appLauncher = "quickshell ipc call launcher toggle"
local terminal = "kitty"
local browser = "zen-beta"
local bluetoothSelector = "quickshell ipc call quickSettings bluetooth"
local wifiSelector = "quickshell ipc call quickSettings wifi"
local notificationCenter = "quickshell ipc call notifications toggle"
local powerMenu = "quickshell ipc call power toggle"
local clipboardManager = "quickshell ipc call clipboard toggle"
local emojiChooser = "quickshell ipc call emojis toggle"
local nightLight = "quickshell ipc call nightLight toggle"
local wallpaperSelector = "quickshell ipc call wallpapers toggle"
local workspaceOverview = "quickshell ipc call workspaces toggle"
local keepAwake = "quickshell ipc call keepAwake toggle"
local discord = "vesktop"
local fileManager = "luciole"
local lockscreen = "~/.local/bin/lock-screen"
local screenshot = "quickshell ipc call screenshot toggle"
local screenRecording = "quickshell ipc call screenshot record"

hl.bind(
  mainMod .. " + SHIFT + ESCAPE",
  hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(appLauncher))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(discord))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(lockscreen))
hl.bind(mainMod .. " + F12", hl.dsp.exec_cmd(keepAwake))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(bluetoothSelector))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(wifiSelector))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(wallpaperSelector))
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd(workspaceOverview))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(clipboardManager))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(emojiChooser))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(nightLight))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd(notificationCenter))
hl.bind(mainMod .. " + ESCAPE", hl.dsp.exec_cmd(powerMenu))
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd(screenshot))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd(screenRecording))

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.kill())
hl.bind(mainMod .. " + P", hl.dsp.window.center())
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + F", hl.dsp.window.float())
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen())

-- hl.bind(mainMod .. " + CTRL + D", hl.dsp.layout("rotatesplit"))
-- hl.bind(mainMod .. " + SHIFT + D", hl.dsp.layout("swapsplit"))

-- scrolling layout
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.layout("swapcol r"))

hl.bind(mainMod .. " + CTRL + left", hl.dsp.layout("move -col"))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.layout("move +col"))

hl.bind(mainMod .. " + equal", hl.dsp.layout("colresize +conf"))
hl.bind(mainMod .. " + minus", hl.dsp.layout("colresize -conf"))

hl.bind(mainMod .. " + comma", hl.dsp.layout("consume_or_expel prev"))
hl.bind(mainMod .. " + period", hl.dsp.layout("consume_or_expel next"))

hl.bind(mainMod .. " + C", hl.dsp.layout("center"))
hl.bind(mainMod .. " + CTRL + F", hl.dsp.layout("fit visible"))

hl.bind(mainMod .. " + SHIFT + mouse_down", hl.dsp.layout("move +200"))
hl.bind(mainMod .. " + SHIFT + mouse_up", hl.dsp.layout("move -200"))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "r+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "r-1" }))

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + bracketleft", hl.dsp.focus({ monitor = "left" }))
hl.bind(mainMod .. " + bracketright", hl.dsp.focus({ monitor = "right" }))
hl.bind(mainMod .. " + SHIFT + bracketleft", hl.dsp.window.move({ monitor = "left" }))
hl.bind(mainMod .. " + SHIFT + bracketright", hl.dsp.window.move({ monitor = "right" }))

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic", follow = false }))

for i = 1, 10 do
  local key = i % 10
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

hl.bind(
  "XF86AudioMute",
  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%-"),
  { locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -q -n1 set 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -q -n1 set 10%-"), { locked = true, repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind("switch:on:Lid Switch", hl.dsp.dpms({ action = "off", monitor = "eDP-1" }), { locked = true })
hl.bind("switch:off:Lid Switch", hl.dsp.dpms({ action = "on", monitor = "eDP-1" }), { locked = true })
