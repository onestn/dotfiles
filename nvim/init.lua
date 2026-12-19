vim.loader.enable()

-- leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Build hooks. They must exist before the first vim.pack.add(), which installs
-- everything in nvim-pack-lock.json at once, so they live here.
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("UserPackHooks", { clear = true }),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "telescope-fzf-native.nvim" and kind ~= "delete" then
      local result = vim.system({ "make" }, { cwd = ev.data.path, text = true }):wait()
      if result.code ~= 0 then
        vim.notify("Failed to build " .. name .. "\n" .. (result.stderr or ""), vim.log.levels.ERROR)
      end
    elseif name == "nvim-treesitter" and kind == "update" then
      -- parsers must match the plugin version
      vim.schedule(function() vim.cmd("TSUpdate") end)
    end
  end,
})

-- load configs
require("config.options")
require("config.keymaps")

-- Plugins are installed and set up in plugin/*.lua, which Nvim sources in
-- alphabetical order after this file (:h load-plugins, :h vim.pack).
