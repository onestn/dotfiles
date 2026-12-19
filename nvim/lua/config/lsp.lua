local M = {}

local ok_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
local capabilities = vim.lsp.protocol.make_client_capabilities()
if ok_cmp then
  capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
end
local ok_files, file_operations = pcall(require, "lsp-file-operations")
if ok_files then
  capabilities = vim.tbl_deep_extend("force", capabilities, file_operations.default_capabilities())
end
M.capabilities = capabilities

-- ruff: ty answers hover for Python, ruff would only add noqa docs
-- rust-analyzer: show inferred types inline, format on save (Python: <leader>cf)
function M.setup_attach()
  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
    callback = function(ev)
      local client = vim.lsp.get_client_by_id(ev.data.client_id)
      if client and client.name == "ruff" then
        client.server_capabilities.hoverProvider = false
      elseif client and client.name == "rust-analyzer" then
        vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
        vim.api.nvim_create_autocmd("BufWritePre", {
          group = vim.api.nvim_create_augroup("UserRustFormat" .. ev.buf, { clear = true }),
          buffer = ev.buf,
          callback = function()
            vim.lsp.buf.format({ bufnr = ev.buf, name = "rust-analyzer", timeout_ms = 2000 })
          end,
        })
      end
    end,
  })
end

function M.setup_diagnostics()
  vim.diagnostic.config({
    signs = {
      text = {
        [vim.diagnostic.severity.HINT]  = "󰠠 ",
        [vim.diagnostic.severity.INFO]  = " ",
        [vim.diagnostic.severity.WARN]  = " ",
        [vim.diagnostic.severity.ERROR] = " ",
      },
    },
    underline = true,
    virtual_text = { source = "if_many" },
    update_in_insert = false,
    severity_sort = true,
  })
end

return M
