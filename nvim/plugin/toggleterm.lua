vim.pack.add({
  { src = "https://github.com/akinsho/toggleterm.nvim", version = vim.version.range("*") },
})

require("util.later")(function()
  require("toggleterm").setup({
    size = 20,
  })
end)
