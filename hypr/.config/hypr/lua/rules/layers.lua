-- Rofi runs as its own layer-shell surface (namespace "rofi"); blur it so the
-- translucent launcher background is readable.
hl.layer_rule({
    match = { namespace = "rofi" },
    blur = true,
    ignore_alpha = 0.2,
})
