vim.pack.add({
  { src = "https://github.com/saecki/crates.nvim", version = vim.version.range("*") },
})

-- Cargo.toml: crate versions inline, completion, K for crate info, <leader>ca to update
vim.api.nvim_create_autocmd("BufReadPre", {
  group = vim.api.nvim_create_augroup("UserLoad_crates", { clear = true }),
  pattern = "Cargo.toml",
  once = true,
  callback = function()
    require("crates").setup({
      lsp = {
        enabled = true,
        actions = true,
        completion = true,
        hover = true,
      },
    })
  end,
})
