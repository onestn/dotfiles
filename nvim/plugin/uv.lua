vim.pack.add({ "https://github.com/benomahony/uv.nvim" })

-- Set up on the first matching filetype, then drop the autocmd for all of them
local group = vim.api.nvim_create_augroup("UserLoad_uv", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "python", "rust" },
  callback = function()
    vim.api.nvim_clear_autocmds({ group = group })
    -- loads telescope for its picker
    require("util.later")(function()
      require("uv").setup({
        picker_integration = true,
      })
    end)
  end,
})
