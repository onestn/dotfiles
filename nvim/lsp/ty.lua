-- Type checking, completion and navigation. Linting and formatting: ruff.lua
-- Installed with `uv tool install ty`
local lsp = require("config.lsp")

return {
  cmd = { "ty", "server" },
  filetypes = { "python" },

  capabilities = lsp.capabilities,
}
