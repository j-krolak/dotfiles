local vars     = require("lua.core.variables")
local bind     = require("lua.core.bind")
local monitors = vars.monitors

local keymaps  = {
  {
    name = "Add to scratchpad",
    keymap = "SUPER + C",
    action = hl.dsp.window.move({ workspace = "special:magic" }),
  },
  {
    name = "Toggle scratchpad",
    keymap = "SUPER + S",
    action = hl.dsp.workspace.toggle_special("magic"),
  },
  {
    name = "Next workspace",
    keymap = "CTRL + ALT + right",
    action = hl.dsp.focus({ workspace = "e+1" }),
  },
  {
    name = "Previous workspace",
    keymap = "CTRL + ALT + left",
    action = hl.dsp.focus({ workspace = "e-1" }),
  },
  {
    name = "Last used workspace",
    keymap = "ALT + Tab",
    action = hl.dsp.focus({ workspace = "previous" }),
  }
}


for i = 1, 8 do
  table.insert(keymaps,
    { name = "Switch to workspace " .. i, keymap = "SUPER + " .. i, action = hl.dsp.focus({ workspace = i }) })

  -- moves window to workspace i without switching to it
  table.insert(keymaps, {
    name   = "Move window to workspace " .. i .. " (silent)",
    keymap = "ALT + SHIFT + " .. i,
    action = hl.dsp.window.move({ workspace = i }),
  })
end

-- same as above but mapped to non-matching workspace numbers (1->1, 2->3, 3->5, 4->7)
local altShiftTargets = { { 1, 1 }, { 2, 3 }, { 3, 5 }, { 4, 7 } }
for _, pair in ipairs(altShiftTargets) do
  table.insert(keymaps, {
    name   = "Move window to workspace " .. pair[2] .. " (silent)",
    keymap = "ALT + CTRL + " .. pair[1],
    action = hl.dsp.window.move({ workspace = pair[2], follow = false }),
  })
end

-- These all assume two real monitors (laptop panel + external), so they
-- don't make sense on a single-monitor machine like the desktop.
if not vars.single_monitor then
  bind.extend(keymaps, bind.dual("Swap active workspaces between monitors", "BACKSLASH",
    hl.dsp.workspace.swap_monitors({ monitor1 = monitors.a, monitor2 = monitors.b })))

  bind.extend(keymaps, {
    { name = "Move window to monitor " .. monitors.a, keymap = "ALT + 1", action = hl.dsp.window.move({ monitor = monitors.a }) },
    { name = "Move window to monitor " .. monitors.b, keymap = "ALT + 2", action = hl.dsp.window.move({ monitor = monitors.b }) },
    { name = "Focus monitor " .. monitors.a,          keymap = "ALT + I", action = hl.dsp.focus({ monitor = monitors.a }) },
    { name = "Focus monitor " .. monitors.b,          keymap = "ALT + O", action = hl.dsp.focus({ monitor = monitors.b }) },
  })
end

return keymaps
