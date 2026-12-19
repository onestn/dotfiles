vim.pack.add({
  "https://github.com/mfussenegger/nvim-dap", -- no version: dap-view needs more than the last release
  { src = "https://github.com/igorlfs/nvim-dap-view", version = vim.version.range("*") },
  "https://github.com/mfussenegger/nvim-dap-python",
})

require("util.later")(function()
  -- Rust: rustaceanvim registers codelldb (installed in mason.lua)
  -- Python: debugpy comes from `uv run --with debugpy`, nothing to install
  require("dap-python").setup("uv")
  require("dap-python").test_runner = "pytest"

  -- The panel opens and closes with the debug session
  require("dap-view").setup({ auto_toggle = true })

  vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
  vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
  vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })
end)
