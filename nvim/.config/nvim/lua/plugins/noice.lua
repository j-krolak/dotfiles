return { {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = { "folke/snacks.nvim" },
  opts = {
    views = {
      -- no border, and the same colours as every other float
      cmdline_popup = {
        border = { style = "none", padding = { 1, 2 } },
        win_options = { winhighlight = { Normal = "NormalFloat", FloatBorder = "FloatBorder" } },
      },
      confirm = { border = { style = "none", padding = { 1, 2 } } },
    },
    routes = {
      {
        filter = {
          event = "notify",
          find = "No information available"
        },
        opts = { skip = true }
      },
      {
        filter = { event = "notify" },
        view = "mini"
      }
    }
  }
} }
