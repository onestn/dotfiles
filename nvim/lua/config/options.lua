-- no plugin uses the Python provider, and looking for it slows down Python files
vim.g.loaded_python3_provider = 0

vim.opt.encoding = "utf-8"
vim.opt.number = true
vim.opt.showcmd = true
vim.opt.ruler = true
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.relativenumber = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.winborder = 'rounded'

vim.opt.clipboard = 'unnamedplus'
-- for paste to outside
vim.g.clipboard = 'osc52'
