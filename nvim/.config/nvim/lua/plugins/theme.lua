return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    transparent = true,
    -- style = "night",
    styles = { sidebars = "transparent", floats = "transparent" },
    on_highlights = function(hl, c)
      -- Roslyn tags `string`, `int` etc. as keywords, which would hide the treesitter type color
      hl["@lsp.type.keyword.cs"] = {}
      hl["@type.builtin.c_sharp"] = { fg = c.yellow }
      -- types and methods are near-identical blues by default
      hl["@type.c_sharp"] = { fg = c.yellow }
      for _, kind in ipairs({ "class", "recordClass", "struct", "recordStruct", "interface", "enum", "delegate", "typeParameter" }) do
        hl["@lsp.type." .. kind .. ".cs"] = { fg = c.yellow }
      end

      hl.NeoTreeTabActive = { fg = c.blue, bold = true }
      hl.NeoTreeTabInactive = { fg = c.dark3 }
      hl.NeoTreeTabSeparatorActive = { fg = c.blue }
      hl.NeoTreeTabSeparatorInactive = { fg = c.dark3 }
    end,
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd.colorscheme("tokyonight")
  end,
}
