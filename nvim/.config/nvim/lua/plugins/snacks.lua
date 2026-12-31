local function pick(source, opts)
  return function()
    Snacks.picker[source](opts)
  end
end

local header = [[
                                             
      ████ ██████           █████      ██
     ███████████             █████ 
     █████████ ███████████████████ ███   ███████████
    █████████  ███    █████████████ █████ ██████████████
   █████████ ██████████ █████████ █████ █████ ████ █████
 ███████████ ███    ███ █████████ █████ █████ ████ █████
██████  █████████████████████ ████ █████ █████ ████ ██████]]

-- The dashboard centers every line on its own, so they need equal widths. Padded
-- here because formatting on save strips trailing spaces.
do
  local lines = vim.split(header, "\n")
  local width = vim.fn.max(vim.tbl_map(vim.fn.strdisplaywidth, lines))
  header = table.concat(vim.tbl_map(function(line)
    return line .. (" "):rep(width - vim.fn.strdisplaywidth(line))
  end, lines), "\n")
end

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      callback = function()
        Snacks.toggle.dim():map("<leader>ud")
      end,
    })
  end,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    quickfile = { enabled = true },
    dashboard = {
      preset = {
        header = header,
        keys = {
          { icon = " ", key = "f", desc = "Find file", action = pick("files", { hidden = true }) },
          { icon = " ", key = "r", desc = "Recent files", action = pick("recent") },
          { icon = " ", key = "s", desc = "Restore session", section = "session" },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
      },
      sections = {
        { section = "header" },
        { section = "keys" },
      },
    },
    image = {
      enabled = true,
      doc = {
        inline = false,
        float = true,
      },
    },
    indent = { enabled = true },
    notifier = { enabled = true },
    picker = {
      enabled = true,
      -- a dimmed editor makes the background stick out behind the rounded border
      layout = { layout = { backdrop = false } },
    },
    words = { enabled = true },
    zen = { toggles = { dim = false } },
    styles = {
      zen = {
        width = 120,
        wo = { signcolumn = "no", number = false },
        -- solid: the see-through backdrop renders as an offset grey block under tmux
        backdrop = { transparent = false, bg = "#191919" },
      },
      -- no backdrop: it renders as an offset grey block under tmux
      float_term = {
        position = "float",
        width = 0.85,
        height = 0.8,
        backdrop = false,
        border = "rounded",
        wo = {
          winbar = "",
          statuscolumn = " ",                                                 -- left padding
          winhighlight = "NormalFloat:Normal,FloatBorder:SnacksPickerBorder", -- same look as the picker
        },
      },
    },
  },
  keys = {
    { "<leader>ff",      pick("files", { hidden = true }),                                         desc = "Find files" },
    { "<leader>fa",      pick("files", { hidden = true, ignored = true }),                         desc = "Find files (all: hidden + ignored)" },
    { "<leader>fg",      pick("grep", { hidden = true }),                                          desc = "Live grep" },
    { "<leader>fh",      pick("help"),                                                             desc = "Help tags" },
    { "<leader>fr",      pick("lsp_references"),                                                   desc = "Find references" },
    { "<leader>fi",      pick("lsp_implementations"),                                              desc = "Find implementations" },
    { "<leader>fo",      pick("lsp_symbols"),                                                      desc = "Find symbol" },
    { "<leader>fd",      pick("diagnostics_buffer"),                                               desc = "Find diagnostics (buffer)" },
    { "<leader>fD",      pick("diagnostics"),                                                      desc = "Find diagnostics (workspace)" },
    { "<leader>fn",      pick("notifications"),                                                    desc = "Notification history" },
    { "<leader>fc",      pick("files", { cwd = vim.fn.stdpath("config") }),                        desc = "Find in Neovim config" },
    { "<leader>fp",      pick("files", { cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy") }), desc = "Find in plugin sources" },
    { "<leader><space>", pick("smart"),                                                            desc = "Smart find (buffers + recent + files)" },
    -- dd / <c-x> in the list deletes the buffer
    { "<leader>bb",      pick("buffers"),                                                          desc = "Buffers" },
    { "<leader>bd",      function() Snacks.bufdelete() end,                                        desc = "Delete buffer (keep window)" },
    { "<leader>bo",      function() Snacks.bufdelete.other() end,                                  desc = "Delete other buffers" },
    { "<leader>z",       function() Snacks.zen() end,                                              desc = "Toggle Zen Mode" },
    { "<leader>Z",       function() Snacks.zen.zoom() end,                                         desc = "Toggle Zoom" },
    { "<leader>.",       function() Snacks.scratch() end,                                          desc = "Toggle Scratch Buffer" },
    { "<leader>S",       function() Snacks.scratch.select() end,                                   desc = "Select Scratch Buffer" },
    { "]]",              function() Snacks.words.jump(vim.v.count1) end,                           desc = "Next reference" },
    { "[[",              function() Snacks.words.jump(-vim.v.count1) end,                          desc = "Prev reference" },
    {
      "<C-\\>",
      function() Snacks.terminal.toggle(nil, { win = { style = "float_term" } }) end,
      mode = { "n", "t", "i" },
      desc = "Toggle terminal",
    },
  },
}
