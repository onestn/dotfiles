vim.pack.add({
  "https://github.com/nvim-telescope/telescope-fzf-native.nvim", -- built by the PackChanged hook in init.lua
  "https://github.com/nvim-telescope/telescope.nvim",
})

require("util.later")(function()
  local telescope = require("telescope")
  local actions = require("telescope.actions")

  telescope.setup({
    defaults = {
      path_display = { "truncate " },
      mappings = {
        i = {
          ["<C-k>"] = actions.move_selection_previous, -- move to prev result
          ["<C-j>"] = actions.move_selection_next, -- move to next result
          ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
        },
      },
    },
  })
  telescope.load_extension("fzf")
end)
