vim.pack.add({ "https://github.com/folke/which-key.nvim" })

vim.o.timeout = true
vim.o.timeoutlen = 300

require("which-key").setup({
  spec = {
    { "<leader>b", group = "Debug" },
    { "<leader>c", group = "Code" },
    { "<leader>e", group = "Explorer" },
    { "<leader>f", group = "Find" },
    { "<leader>n", group = "Noice" },
    { "<leader>r", group = "Run" },
    { "<leader>R", group = "Rust" },
    { "<leader>s", group = "REPL" },
    { "<leader>t", group = "Terminal" },
  },
})
