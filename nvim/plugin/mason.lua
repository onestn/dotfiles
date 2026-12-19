vim.pack.add({ "https://github.com/mason-org/mason.nvim" })

-- Language servers start before the deferred setup() below
vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH

require("util.later")(function()
  require("mason").setup({ PATH = "skip" })

  -- Language servers and tools that Mason installs. Python servers come from
  -- `uv tool install ruff ty`, rust-analyzer from rustup.
  -- Which servers run is decided by the files in lsp/, not by Mason.
  local registry = require("mason-registry")
  local missing = vim.tbl_filter(function(name)
    return not registry.is_installed(name)
  end, { "lua-language-server", "tree-sitter-cli", "codelldb" })
  if #missing > 0 then
    registry.refresh(function()
      for _, name in ipairs(missing) do
        registry.get_package(name):install()
      end
    end)
  end
end)
