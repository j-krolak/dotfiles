local vars = require("lua.core.variables")

-- 1-5 on the laptop panel, 6-8 on the external one. With a single monitor all
-- go there: a workspace assigned to a missing output can't be persistent.
for i = 1, 8 do
	local monitor = (vars.single_monitor or i > 5) and vars.monitors.b or vars.monitors.a
	hl.workspace_rule({ workspace = tostring(i), monitor = monitor, default = true, persistent = true })
end
