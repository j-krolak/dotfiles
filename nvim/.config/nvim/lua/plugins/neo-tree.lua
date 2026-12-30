return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  cmd = "Neotree",
  keys = {
    { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle Neo-tree" },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  config = function()
    require("neo-tree").setup({
      default_component_configs = {
        file_size = { enabled = false },
        last_modified = { enabled = false },
      },
      filesystem = {
        -- oil.nvim opens directories (`nvim .`)
        hijack_netrw_behavior = "disabled",
        follow_current_file = {
          enabled = true,
        },

        filtered_items = {
          hide_dotfiles = false,
        },

        window = {
          position = "right",
          mappings = {
            ["R"] = "easy_dotnet_new_item",
          },
        },

        commands = {
          easy_dotnet_new_item = function(state)
            local node = state.tree:get_node()
            local path = node.type == "directory" and node.path or vim.fs.dirname(node.path)
            require("easy-dotnet").create_item(path)
          end,
        },
      },
      event_handlers = {
        {
          event = "neo_tree_buffer_enter",
          handler = function()
            vim.opt_local.number = true
            vim.opt_local.relativenumber = true
          end,
        },
      },
    })
  end,
}
