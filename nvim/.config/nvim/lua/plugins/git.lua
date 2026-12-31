return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns

        local function hunk(direction, diff_key)
          return function()
            if vim.wo.diff then
              vim.cmd.normal({ diff_key, bang = true })
            else
              gs.nav_hunk(direction)
            end
          end
        end

        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end
        local function range()
          return { vim.fn.line('.'), vim.fn.line('v') }
        end

        map('n', ']h', hunk('next', ']c'), 'Next git hunk')
        map('n', '[h', hunk('prev', '[c'), 'Previous git hunk')
        map('n', '<leader>gD', function()
          if vim.wo.diff then
            vim.cmd('diffoff!')
          else
            gs.diffthis()
          end
        end, 'Toggle git diff (split)')
        map('n', '<leader>gp', gs.preview_hunk, 'Preview hunk')
        map('n', '<leader>gi', gs.preview_hunk_inline, 'Preview hunk inline')
        map('n', '<leader>gb', gs.blame_line, 'Blame line')
        map('n', '<leader>gB', gs.toggle_current_line_blame, 'Toggle inline blame')
        map('n', '<leader>gw', gs.toggle_word_diff, 'Toggle word diff')
        map('n', '<leader>gs', gs.stage_hunk, 'Stage hunk')
        map('v', '<leader>gs', function() gs.stage_hunk(range()) end, 'Stage selected lines')
        map('n', '<leader>gr', gs.reset_hunk, 'Reset hunk')
        map('v', '<leader>gr', function() gs.reset_hunk(range()) end, 'Reset selected lines')
        map('n', '<leader>gS', gs.stage_buffer, 'Stage buffer')
        map('n', '<leader>gR', gs.reset_buffer, 'Reset buffer')
        map('n', '<leader>gq', gs.setqflist, 'Hunks to quickfix')
        map({ 'o', 'x' }, 'ih', gs.select_hunk, 'Inner hunk')
      end,
    }
  },
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = {
      {
        "<leader>gd",
        function()
          local lifecycle = require("codediff.ui.lifecycle")
          local session = require("codediff.ui.lifecycle.session")

          -- Close an already open diff tab, otherwise open a new one.
          for tabpage in pairs(session.get_active_diffs()) do
            if vim.api.nvim_tabpage_is_valid(tabpage) then
              vim.api.nvim_set_current_tabpage(tabpage)
              lifecycle.close(tabpage)
              return
            end
          end

          vim.cmd("CodeDiff")
        end,
        desc = "CodeDiff: toggle",
      },
      { "<leader>gh", "<cmd>CodeDiff history %<cr>",                            desc = "CodeDiff: file history" },
      { "<leader>gh", ":CodeDiff history<cr>",                                  mode = "x",                                           desc = "CodeDiff: history of selected lines" },
      { "<leader>gH", "<cmd>CodeDiff history origin/main...HEAD --reverse<cr>", desc = "CodeDiff: branch history (origin/main..HEAD)" },
    },
    opts = {
      history = {
        view_mode = "tree"
      },
      explorer = {
        position = "bottom"
      },
      keymaps = {
        view = {
          next_file = "<C-j>",
          prev_file = "<C-k>",
        },
      },
    },
  },
  {
    "georgeguimaraes/review.nvim",
    -- dir = "/home/jakub/projects/review.nvim",
    version = "*",
    dependencies = {
      "esmuellert/codediff.nvim",
      "MunifTanjim/nui.nvim",
    },
    event = "VeryLazy",
    keys = {
      { "<leader>rr", "<cmd>Review<cr>",         desc = "Review working tree" },
      { "<leader>rc", "<cmd>Review commits<cr>", desc = "Review commits" },
      { "<leader>rb", "<cmd>Review branch<cr>",  desc = "Review branch" },
      { "<leader>ra", ":Review note<cr>",        mode = { "n", "v" },            desc = "Review: note here" },
      { "<leader>re", "<cmd>Review edit<cr>",    desc = "Review: edit comment" },
      { "<leader>rd", "<cmd>Review delete<cr>",  desc = "Review: delete comment" },
      { "<leader>rx", "<cmd>Review export<cr>",  desc = "Review: export" },
    },
    config = function(_, opts)
      require("review").setup(opts)
      -- the comment popup hardcodes the editor background inside a float-coloured border
      local popup = require("review.popup")
      local open = popup.open
      popup.open = function(...)
        open(...)
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          if vim.wo[win].winhighlight == "Normal:Normal,FloatBorder:FloatBorder" then
            vim.wo[win].winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder"
          end
        end
      end
    end,
    opts = {},
  }
}
