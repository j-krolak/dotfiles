return {
  "rachartier/tiny-inline-diagnostic.nvim",
  event = "VeryLazy",
  priority = 1000,
  opts = {
    options = {
      show_source = { enabled = true },
      show_all_diags_on_cursorline = true,
      override_open_float = true, -- hide while the <C-w>d / gl float is open
    },
  },
}
