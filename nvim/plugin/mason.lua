vim.pack.add({
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
})

-- setup() also prepends mason/bin to PATH
require("mason").setup({})

-- Python servers come from `uv tool install ruff ty`, rust-analyzer from rustup.
-- Which servers run is decided by the files in lsp/, not by Mason.
require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls" },
  automatic_enable = false,
})
