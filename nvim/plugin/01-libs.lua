-- Shared dependencies of the other plugins
vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
})

require("nvim-web-devicons").set_icon({
  gql = {
    icon = " ",
    color = "#e535ab",
    cterm_color = "199",
    name = "GraphQL",
  },
})
