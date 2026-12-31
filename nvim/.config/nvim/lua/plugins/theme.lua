return {
  "loctvl842/monokai-pro.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("monokai-pro").setup({
      -- darker than stock (#2d2a2e); keep in sync with kitty/monokai-pro.conf
      override_palette = function()
        return { background = "#191919", dark1 = "#131313", dark2 = "#0e0e0e" }
      end,
      -- the theme paints the picker with the darker sidebar colour; see below
      disabled_plugins = { "folke/snacks.nvim" },
      override = function(c)
        local float = c.editorSuggestWidget.background
        return {
          -- floats have no border, only this lighter background
          NormalFloat = { bg = float, fg = c.editor.foreground },
          FloatBorder = { bg = float, fg = c.base.dimmed3 },
          FloatTitle = { bg = float, fg = c.base.yellow, bold = true },
          -- links to Normal, which leaves editor-coloured boxes inside the float
          CodeDiffHelpDesc = { fg = c.editor.foreground },
          -- grey on grey by default
          PmenuSel = { bg = c.base.dimmed4, bold = true },
          BlinkCmpLabel = { fg = c.base.dimmed1 },
          BlinkCmpLabelMatch = { fg = c.base.yellow, bold = true },
          -- invisible by default, but plugins use it for text
          NonText = { fg = c.base.dimmed3 },
          SnacksIndent = { fg = c.base.dimmed4 },
          -- picker: https://github.com/loctvl842/monokai-pro.nvim/issues/143
          SnacksPicker = { bg = c.editor.background, fg = c.base.dimmed1 },
          SnacksPickerBorder = { bg = c.editor.background, fg = c.base.yellow },
          SnacksPickerTitle = { bg = c.editor.background, fg = c.base.yellow, bold = true },
          -- the picker's outer box takes its title from SnacksTitle, not SnacksPickerTitle
          SnacksTitle = { link = "SnacksPickerTitle" },
          SnacksPickerToggle = { bg = c.editor.background, fg = c.base.cyan },
          SnacksPickerTree = { fg = c.editorLineNumber.foreground },
          SnacksPickerDirectory = { fg = c.base.dimmed2 },
          SnacksPickerDir = { fg = c.base.dimmed2 },
          SnacksPickerListCursorLine = { bg = c.base.dimmed5, bold = true },
          SnacksPickerSearch = { link = "IncSearch" },
          Directory = { fg = c.sideBar.foreground, bg = "NONE" },
          -- the theme's diff backgrounds barely differ from the editor's; these are its
          -- green / red / orange mixed into it (CodeDiff derives its colours from them)
          DiffAdd = { fg = "NONE", bg = "#333c2a" },
          DiffDelete = { fg = "NONE", bg = "#42262d" },
          DiffChange = { fg = "NONE", bg = "#342822" },
          DiffText = { fg = "NONE", bg = "#5d3f30" },
          Added = { fg = c.base.green },
          Removed = { fg = c.base.red },
          CodeDiffGutterInsertNumber = { fg = c.base.green },
          CodeDiffGutterDeleteNumber = { fg = c.base.red },
        }
      end,
    })
    vim.cmd.colorscheme("monokai-pro")
  end,
}
