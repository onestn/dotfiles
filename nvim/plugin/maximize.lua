vim.pack.add({ "https://github.com/declancm/maximize.nvim" })

require("util.later")(function()
  require("maximize").setup({})
end)
