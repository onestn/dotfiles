vim.pack.add({ "https://github.com/Vigemus/iron.nvim" })

-- Set up on the first matching filetype, then drop the autocmd for all of them
local group = vim.api.nvim_create_augroup("UserLoad_iron", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "python", "lua", "sh", "rust", "scala", "zig" },
  callback = function()
    vim.api.nvim_clear_autocmds({ group = group })
    require("util.later")(function()
      local iron = require("iron.core")
      iron.setup({
        config = {
          repl_definition = {
            python = { command = {
              "uv",
              "run",
              "--with",
              "ipython",
              "ipython",
              "--no-autoindent"
              },
            },
            lua    = { command = { "lua" } },
            sh     = { command = { "bash" } },
            rust   = { command = { "evcxr" } },
          },
          repl_open_cmd = require("iron.view").split.vertical.botright(0.4),
          preferred = { "python", "lua", "sh", "rust" },
        },
        highlight = { italic = true },
        ignore_blank_lines = true,
      })
    end)
  end,
})
