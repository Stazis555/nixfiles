local blue_mic_card = [[arecord -l | rg Blue | rg -o 'card [0-9]+' | tr -d 'card ']]

local commands = {
  { command = "easyeffects --service-mode --hide-window" },
  -- { command = "waypaper --restore && sleep 1 && waypaper --random" },
  { command = "waypaper --random" },
  { command = "mako" },
  { command = "hyprctl setcursor rose-pine-hyprcursor 28" },
  { command = "systemctl --user start hyprpolkitagent" },
  { command = "sleep 2 && vesktop", rules = { workspace = "4 silent" } },
  -- { command = "sleep 2 && serein", rules = { workspace = "4 silent" } },
  { command = "sleep 3 && Telegram", rules = { workspace = "4 silent" } },
  { command = "steam" },
  { command = "1password", rules = { workspace = "6 silent" } },
  -- { command = [[amixer -c $(]] .. blue_mic_card .. [[) set "Mic" playback 5%]] },
  { command = "qbittorrent", rules = { workspace = "6 silent" } },
  { command = "wl-paste --watch cliphist store" },
  { command = "sleep 3 && hyprctl keyword general:layout hy3" },
}

hl.on("hyprland.start", function()
  for _, item in ipairs(commands) do
    hl.exec_cmd(item.command, item.rules)
  end
end)
