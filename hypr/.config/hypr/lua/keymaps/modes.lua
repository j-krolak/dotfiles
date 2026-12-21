local zoom       = require("lua.core.zoom")

return {
	{
		name = "Zoom in (hold)",
		keymap = "SUPER + EQUAL",
		action = function() zoom.hold(1) end,
		on_release = function() zoom.release() end
	},
	{
		name = "Zoom out (hold)",
		keymap = "SUPER + MINUS",
		action = function() zoom.hold(-1) end,
		on_release = function() zoom.release() end
	},
	{
		name = "Reset zoom",
		keymap = "SUPER + 0",
		action = function() zoom.reset() end
	},
}
