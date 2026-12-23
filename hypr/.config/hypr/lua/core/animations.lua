hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })

-- Everything is off unless a leaf below turns it back on.
hl.animation({ leaf = "global", enabled = false })

hl.animation({ leaf = "specialWorkspace", enabled = false, speed = 0.2, bezier = "easeOutQuint", style = "slidevert" })
hl.animation({ leaf = "border", enabled = true, speed = 3, bezier = "easeOutQuint" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 4, bezier = "easeOutQuint" })
