return { {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = { "folke/snacks.nvim" },
  opts = {
    views = {
      cmdline_popup = { border = { style = "single" } },
      confirm = { border = { style = "single" } },
      popup = { border = { style = "single" } },
      hover = { border = { style = "single" } },
    },
    presets = {
      lsp_doc_border = true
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
