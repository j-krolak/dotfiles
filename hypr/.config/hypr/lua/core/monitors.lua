local vars = require("lua.core.variables")

-- HDMI-A-1 stays pinned at a fixed 0x0 origin at all times so its global
-- coordinate space never shifts when eDP-1 is enabled/disabled (lid switch).
-- If HDMI moved (e.g. via position = "auto"), windows already tiled there
-- would keep their old global coordinates and end up misplaced.
-- "highres" = native resolution at its best refresh rate (75Hz here); "preferred"
-- gives 60Hz and "highrr" drops to 1024x768.
hl.monitor({ output = vars.monitors.b, mode = "highres", position = "0x0", scale = 1 })

-- Unconditional: without a rule Hyprland auto-picks scale 1.5 for the laptop
-- panel. A rule for an absent output (desktop) is a no-op.
hl.monitor({ output = vars.monitors.a, mode = "1920x1080@60", position = "auto-right", scale = 1 })

for state, action in pairs({ on = "close", off = "open" }) do
  hl.bind("switch:" .. state .. ":Lid Switch", hl.exec("~/.config/hypr/scripts/lid.sh " .. action), { locked = true })
end
