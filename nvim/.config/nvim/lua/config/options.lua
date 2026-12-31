vim.opt.clipboard = "unnamedplus"
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.softtabstop = 2
vim.opt.wrap = false
vim.opt.fillchars:append({ diff = " " })

vim.o.cursorline = true

vim.opt.title = true
vim.opt.splitright = true

vim.wo.signcolumn = "yes"
vim.opt.list = true
-- vim.opt.listchars = vim.opt.listchars + "space:·"

vim.o.foldmethod = "indent"
vim.o.foldtext = ""
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
vim.opt.fillchars:append({ fold = "·", foldopen = "▾", foldclose = "▸", foldsep = " " })

vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.scrolloff = 8
