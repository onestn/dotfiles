vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

local later = require("util.later")

-- Parsers are compiled with the tree-sitter CLI that mason.lua installs. On a new
-- machine it arrives during the first start, the parsers on the next one.
later(function()
  if vim.fn.executable("tree-sitter") == 0 then return end
  require("nvim-treesitter").install({
    "rust", "python", "toml", "bash", "json", "yaml", "regex", "html", "sql",
  })
end)

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
  callback = function(ev)
    -- The first use of a language compiles its queries (50-100 ms), so a file
    -- opened at startup is shown with regex syntax first.
    later(function()
      -- filetypes without a parser keep regex syntax
      if vim.api.nvim_buf_is_valid(ev.buf) then pcall(vim.treesitter.start, ev.buf) end
    end)
  end,
})
