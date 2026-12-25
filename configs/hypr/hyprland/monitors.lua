-- Laptop
hl.monitor({
  output   = "eDP-1",
  mode     = "1920x1080@60",
  position = "auto",
  scale    = 1,
})

-- PC
hl.monitor({
  output   = "HDMI-A-1",
  mode     = "3840x2160@120",
  position = "auto",
  scale    = 1,
})

-- Fallback
hl.monitor({
  output   = "",
  mode     = "prefered",
  position = "auto",
  scale    = 1,
})
