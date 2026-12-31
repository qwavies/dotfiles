hl.on("hyprland.start", function()
  hl.exec_cmd("quickshell --daemonize")
  -- hl.exec_cmd("awww-daemon") -- TODO: replace with quickshell
  -- hl.exec_cmd("waybar") -- TODO: replace with quickshell
  -- hl.exec_cmd("swaync") -- TODO: replace with quickshell
  hl.exec_cmd("hypridle") -- TODO: replace with quickshell
  hl.exec_cmd("wezterm-mux-server --daemonize")
  hl.exec_cmd("blueman-applet")
  hl.exec_cmd("nm-applet")
end)
