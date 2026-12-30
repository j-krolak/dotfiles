return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",

		lazy = false,
		config = function()
			-- skips parsers that are already installed
			require('nvim-treesitter').install({
				"bash", "c", "c_sharp", "css", "fish", "html", "javascript", "json", "kotlin", "lua",
				"markdown", "markdown_inline", "query", "regex", "rust", "toml", "tsx", "typescript",
				"typst", "vim", "vimdoc", "vue", "yaml",
			})

			vim.api.nvim_create_autocmd('FileType', {
				callback = function()
					if pcall(vim.treesitter.start) then
						vim.wo[0][0].foldmethod = "expr"
						vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
						vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		opts = {
			multiline_threshold = 1, -- collapse each context to a single line (IDE-like)
		},
	},
	{
		-- main branch API: https://github.com/nvim-treesitter/nvim-treesitter-textobjects/tree/main
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		dependencies = "nvim-treesitter/nvim-treesitter",
		config = function()
			require("nvim-treesitter-textobjects").setup({
				select = { lookahead = true },
				move = { set_jumps = true },
			})

			local select = require("nvim-treesitter-textobjects.select")
			for keys, query in pairs({
				af = "@function.outer",
				["if"] = "@function.inner",
				ac = "@class.outer",
				ic = "@class.inner",
			}) do
				vim.keymap.set({ "x", "o" }, keys, function()
					select.select_textobject(query, "textobjects")
				end, { desc = query })
			end

			local move = require("nvim-treesitter-textobjects.move")
			vim.keymap.set({ "n", "x", "o" }, "]f", function()
				move.goto_next_start("@function.outer", "textobjects")
			end, { desc = "Next function" })
			vim.keymap.set({ "n", "x", "o" }, "[f", function()
				move.goto_previous_start("@function.outer", "textobjects")
			end, { desc = "Previous function" })
		end,
	},
}
