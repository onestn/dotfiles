-- Rust: rust-analyzer plus :RustLsp (explain errors, expand macros, run, debug).
-- It starts rust-analyzer itself, so there must be no lsp/rust_analyzer.lua.
vim.g.rustaceanvim = {
  server = {
    capabilities = require("config.lsp").capabilities,
    default_settings = {
      ["rust-analyzer"] = {
        cargo = { allFeatures = true },
        checkOnSave = true,
        check = { command = "clippy" },
        procMacro = { enable = true },
      },
    },
  },
}

vim.pack.add({
  { src = "https://github.com/mrcjkb/rustaceanvim", version = vim.version.range("^9") },
})
