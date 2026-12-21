hl.config({
  debug = {
    suppress_errors = true,
  },

  general = {
    gaps_in       = 0,
    gaps_out      = 0,
    border_size   = 1,

    layout        = "dwindle",
    allow_tearing = false,

    col           = {
      active_border   = "rgb(2b344d)",
      inactive_border = "rgb(232426)",
    },
  },

  decoration = {
    inactive_opacity = 0.9,
    rounding         = 0,
    blur             = {
      enabled = true,
      size    = 2,
      passes  = 2,
    },
  },

  cursor = {
    inactive_timeout    = 3,
    no_hardware_cursors = 0,

  },

  dwindle = {
    preserve_split = true,
    -- NOTE: the old config also set `pseudotile = true`, but that key no
    -- longer exists in Hyprland 0.55's dwindle schema, so it's dropped here.
  },

  ecosystem = {
    no_update_news = true,
  },

  misc = {
    force_default_wallpaper  = 0,
    disable_splash_rendering = true,
    disable_hyprland_logo    = true,
  },
})
