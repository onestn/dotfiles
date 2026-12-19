vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  -- config.lsp needs the capabilities of these two
  "https://github.com/antosha417/nvim-lsp-file-operations",
  "https://github.com/hrsh7th/cmp-nvim-lsp",
})

local lsp = require("config.lsp")
lsp.setup_diagnostics()
lsp.setup_attach()
vim.lsp.enable(require("util.lsp_servers").get_servers())
