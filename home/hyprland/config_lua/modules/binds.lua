local terminal = "kitty -o allow_remote_control=yes"
local file_manager = "nautilus"
local main_mod = "SUPER"
local layout_main_mod = "SUPER + ALT"

local blue_mic_card = [[arecord -l | rg Blue | rg -o 'card [0-9]+' | tr -d 'card ']]
local mic_volume = [[amixer -c $(]] .. blue_mic_card .. [[) get 'Mic' | rg -o '[0-9]+%' | head -1]]

hl.bind(main_mod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(main_mod .. " + SHIFT + C", hl.dsp.window.close())
hl.bind(main_mod .. " + B", hl.dsp.exec_cmd(file_manager))
hl.bind(main_mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(main_mod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(main_mod .. " + P", hl.dsp.window.pseudo())
-- hl.bind(main_mod .. " + B", hl.dsp.layout("togglesplit"))
hl.bind(main_mod .. " + T", hl.dsp.layout("swapsplit"))
hl.bind(main_mod .. " + SPACE", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(main_mod .. " + SHIFT + SPACE", hl.dsp.exec_cmd("rofi -show run"))

for i = 1, 10 do
  local key = i % 10
  hl.bind(main_mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(main_mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(main_mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(main_mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(main_mod .. " + ALT + S", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | wl-copy]]))
hl.bind(main_mod .. " + ALT + SHIFT + S", hl.dsp.exec_cmd("grimblast --freeze copy area | grim"))
hl.bind(main_mod .. " + F", hl.dsp.window.fullscreen())

hl.bind(
  main_mod .. " + Y",
  hl.dsp.exec_cmd(
    [[amixer -c $(]]
      .. blue_mic_card
      .. [[) sset 'Mic' playback 5%+ | notify-desktop -u low "Mic volume: $(]]
      .. mic_volume
      .. [[)"]]
  )
)
hl.bind(
  main_mod .. " + SHIFT + Y",
  hl.dsp.exec_cmd(
    [[amixer -c $(]]
      .. blue_mic_card
      .. [[) sset 'Mic' playback 5%- | notify-desktop -u low "Mic volume: $(]]
      .. mic_volume
      .. [[)"]]
  )
)

hl.bind(main_mod .. " + mouse:272", hl.dsp.exec_cmd("hyprctl keyword dwindle:smart_split 1"))
hl.bind(main_mod .. " + mouse:272", hl.dsp.exec_cmd("hyprctl keyword dwindle:smart_split 0"), { release = true })
hl.bind(main_mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(main_mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- hy3 exposes native Lua dispatcher factories when the plugin is loaded.
-- local hy3 = hl.plugin.hy3
-- if hy3 ~= nil then
-- hl.bind(hy3_main_mod .. " + d", hy3.make_group("h", { toggle = true }))
-- hl.bind(hy3_main_mod .. " + v", hy3.make_group("v", { toggle = true }))
-- hl.bind(hy3_main_mod .. " + t", hy3.make_group("tab", { toggle = true }))
-- hl.bind(hy3_main_mod .. " + f", hy3.change_focus("raise"))
-- hl.bind(hy3_main_mod .. " + SHIFT + f", hy3.change_focus("lower"))
-- hl.bind(hy3_main_mod .. " + x", hy3.lock_tab())
-- hl.bind(hy3_main_mod .. " + e", hy3.expand("expand"))
-- hl.bind(hy3_main_mod .. " + SHIFT + e", hy3.expand("base"))
-- hl.bind(hy3_main_mod .. " + g", hy3.change_group("opposite"))
--
-- hl.bind(main_mod .. " + left", hy3.move_focus("l"))
-- hl.bind(main_mod .. " + right", hy3.move_focus("r"))
-- hl.bind(main_mod .. " + up", hy3.move_focus("u"))
-- hl.bind(main_mod .. " + down", hy3.move_focus("d"))
-- hl.bind(main_mod .. " + SHIFT + left", hy3.move_window("l"))
-- hl.bind(main_mod .. " + SHIFT + right", hy3.move_window("r"))
-- hl.bind(main_mod .. " + SHIFT + up", hy3.move_window("u"))
-- hl.bind(main_mod .. " + SHIFT + down", hy3.move_window("d"))
-- end

-- Scrolling
-- hl.bind(layout_main_mod .. " + left", hl.dsp.layout("swapcol l"))
-- hl.bind(layout_main_mod .. " + right", hl.dsp.layout("swapcol r"))
-- hl.bind(hy3_main_mod .. " + f", hl.dsp.layout("fit_into_view"))
-- hl.bind(layout_main_mod .. " + f", hl.dsp.layout("center"))
-- hl.bind(layout_main_mod .. " + comma", hl.dsp.layout("colresize +conf"))
-- hl.bind(layout_main_mod .. " + down", hl.dsp.window.resize({ y = -20, x = 0, relative = true }))
-- hl.bind(layout_main_mod .. " + up", hl.dsp.window.resize({ y = 20, x = 0, relative = true }))
-- hl.bind(main_mod .. " + left", hl.dsp.layout("focus l"))
-- hl.bind(main_mod .. " + right", hl.dsp.layout("focus r"))

-- Track LMB without swallowing ordinary clicks. Gesture + LMB switches one workspace.
local left_click_held = false
local chord_used = false
hl.bind("mouse:272", function()
  left_click_held = true
  chord_used = false
end, { non_consuming = true })
hl.bind("mouse:272", function()
  left_click_held = false
  chord_used = false
end, { release = true, non_consuming = true })

local function mx_gesture(direction)
  if left_click_held then
    if not chord_used then
      chord_used = true
      hl.dispatch(hl.dsp.focus({ workspace = direction == "left" and "e+1" or "e-1" }))
    end
  else
    hl.dispatch(hl.dsp.layout(direction == "left" and "move -40" or "move +40"))
  end
end

hl.bind("CTRL + ALT + left", function()
  mx_gesture("left")
end)
hl.bind("CTRL + ALT + right", function()
  mx_gesture("right")
end)
-- End

-- Dwindle: focus with SUPER, move with SHIFT, resize with ALT.
hl.bind(main_mod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(main_mod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(main_mod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(main_mod .. " + down", hl.dsp.focus({ direction = "d" }))
hl.bind(main_mod .. " + SHIFT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind(main_mod .. " + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(main_mod .. " + SHIFT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind(main_mod .. " + SHIFT + down", hl.dsp.window.move({ direction = "d" }))

hl.bind(layout_main_mod .. " + left", hl.dsp.window.resize({ x = -20, y = 0, relative = true }))
hl.bind(layout_main_mod .. " + right", hl.dsp.window.resize({ x = 20, y = 0, relative = true }))
hl.bind(layout_main_mod .. " + up", hl.dsp.window.resize({ x = 0, y = 20, relative = true }))
hl.bind(layout_main_mod .. " + down", hl.dsp.window.resize({ x = 0, y = -20, relative = true }))

hl.bind(main_mod .. " + W", hl.dsp.exec_cmd("dms ipc launcher toggle"))
hl.bind(main_mod .. " + C", hl.dsp.exec_cmd("dms ipc clipboard toggle"))
hl.bind(main_mod .. " + ESCAPE", hl.dsp.exec_cmd("dms ipc powermenu toggle"))
hl.bind(main_mod .. " + SHIFT + comma", hl.dsp.exec_cmd("waypaper --random"))
hl.bind(main_mod .. " + comma", hl.dsp.exec_cmd("waypaper"))

hl.bind(
  "XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 2%+"),
  { repeating = true }
)
hl.bind(
  "XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 2%-"),
  { repeating = true }
)
