hl.config({
  input = {
    kb_layout     = "pl",

    accel_profile = "adaptive",

    mouse_refocus = false,

    touchpad      = {
      natural_scroll          = true,
      scroll_factor           = 0.2,
      disable_while_typing    = false,
      middle_button_emulation = false,
    },
  },
})

hl.device({
  name = "kb066-mac-keyboard",
  kb_options = "altwin:swap_lalt_lwin",
})

hl.gesture({
  fingers   = 3,
  direction = "horizontal",
  action    = "workspace",
})

local function in_scratchpad()
  return hl.get_active_special_workspace() ~= nil
end

local function toggle_scratchpad()
  hl.dispatch(hl.dsp.workspace.toggle_special("magic"))
end

hl.gesture({
  fingers   = 3,
  direction = "up",
  action    = function()
    if in_scratchpad() then
      local ws = hl.get_active_monitor().active_workspace
      hl.dispatch(hl.dsp.window.move({ workspace = tostring(ws.id) }))
    else
      toggle_scratchpad()
    end
  end,
})

hl.gesture({
  fingers   = 3,
  direction = "down",
  action    = function()
    if in_scratchpad() then
      toggle_scratchpad()
    else
      hl.dispatch(hl.dsp.window.move({ workspace = "special:magic" }))
    end
  end,
})
