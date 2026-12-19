vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

local lsp = require("config.lsp")
lsp.setup_diagnostics()
lsp.setup_attach()
vim.lsp.enable(require("util.lsp_servers").get_servers())
