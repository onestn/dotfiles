-- Linting, formatting and import sorting. Types: ty.lua
-- Installed with `uv tool install ruff`
local lsp = require("config.lsp")

return {
  cmd = { "ruff", "server" },
  filetypes = { "python" },

  init_options = {
    settings = {
      logLevel = "warn",
      lint = {
        enable = true,
        -- same as Zed: import sorting, unused and star imports
        ignore = { "I001", "F401", "F403", "F405" },
      },
    },
  },

  capabilities = lsp.capabilities,
}
