hl.monitor({
  output = "DP-1",
  mode = "3440x1440@360",
  position = "0x0",
  scale = 1,
  bitdepth = 10,
  -- vrr = 2,
  -- cm = "auto",
})

hl.monitor({
  output = "HDMI-A-2",
  mode = "1920x1080",
  position = "640x1440",
  scale = 1.5,
})

hl.config({
  -- misc = {
  --   vrr = 2,
  -- },
  quirks = {
    prefer_hdr = 2,
  },
  render = {
    cm_auto_hdr = 1,
    -- direct_scanout = 1,
  },
})
