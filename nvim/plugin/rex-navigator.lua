-- <C-h/j/k/l> across Neovim windows and Rex panes. Maps keys only inside Rex.
-- The Rex half is loaded from rex/init.lua.
vim.pack.add({
  { src = "https://github.com/baggiponte/rex-navigator.nvim", version = vim.version.range("*") },
})

require("rex-navigator").setup()
