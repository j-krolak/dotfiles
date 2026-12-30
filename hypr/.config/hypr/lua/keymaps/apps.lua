local vars         = require("lua.core.variables")
local programs     = vars.programs

local appLaunchers = {
	T = programs.terminal,
	Z = programs.browser,
	D = programs.files,
}

local keymaps      = {
	{
		name = "Terminal (alt)",
		keymap = "ALT + SHIFT + T",
		action = hl.exec(programs.terminal)
	},

	{
		name = "Color picker",
		keymap = "SUPER + P",
		action = hl.exec("hyprpicker -a")
	},
	{
		name = "App launcher",
		keymap = "ALT + W",
		action = hl.exec("~/.local/bin/launch_rofi.sh -show drun -show-icons")
	},

	{
		name = "Calculator",
		keymap = "ALT + C",
		action = hl.exec("rofi -show calc -modi calc -no-show-match -no-sort -calc-command 'echo -n \"{result}\" | wl-copy' -theme ~/.config/rofi/launchers/type-1/rofi-style.rasi")
	},

	{
		name = "Lock screen",
		keymap = "ALT + CTRL + L",
		action = hl.exec("pidof hyprlock || hyprlock")
	},
	{
		name = "Toggle voxtype dictation",
		keymap = "ALT + SHIFT + D",
		action = hl.exec("voxtype record toggle")
	},
	{
		name = "Toggle wayscriber",
		keymap = "SUPER + W",
		action = hl.exec("wayscriber --daemon-toggle")
	},
}

for key, program in pairs(appLaunchers) do
	table.insert(keymaps, { name = "Launch " .. program, keymap = "SUPER + " .. key, action = hl.exec(program) })
end

return keymaps
