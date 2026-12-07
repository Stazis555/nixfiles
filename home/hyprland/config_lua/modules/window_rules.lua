hl.window_rule({
  name = "windowrule-1",
  match = { class = ".*" },
  suppress_event = "maximize",
})

hl.window_rule({
  name = "waypaper",
  match = { initial_class = "(waypaper)" },
  float = true,
})

hl.window_rule({
  name = "screen-share-picker",
  match = { class = "^hyprland-share-picker$" },
  float = true,
  center = true,
})

hl.window_rule({
  name = "windowrule-2",
  match = { initial_class = "(bevy)" },
  float = true,
})

hl.window_rule({
  name = "windowrule-3",
  match = { class = "(vesktop)" },
  workspace = "4 silent",
  no_initial_focus = true,
  scrolling_width = 0.5,
})

hl.window_rule({
  name = "windowrule-4",
  match = { class = "(steam)" },
  workspace = "5 silent",
  no_initial_focus = true,
})

-- Original disabled rule kept as a native Lua comment:
-- hl.window_rule({
--   name = "windowrule-5",
--   match = { class = "^(steam_app_.*|.*[Ww]ine.*)$" },
--   workspace = "8 silent",
-- })

hl.window_rule({
  name = "windowrule-6",
  match = {
    class = "(steam)",
    title = "^(notification)(.*)$",
  },
  workspace = "unset",
})

-- Keep rendering
hl.window_rule({
  match = {
    class = "^steam_app_[0-9]+$",
  },
  render_unfocused = true,
})

hl.window_rule({
  name = "firefox",
  match = {
    class = "firefox",
  },
  scrolling_width = 0.5,
})

hl.window_rule({
  name = "steam_friends",
  match = {
    class = "steam",
    title = "Friends List",
  },
  scrolling_width = 0.1,
})
