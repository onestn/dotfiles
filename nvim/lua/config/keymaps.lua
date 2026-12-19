-- All keymaps live here. Group names shown by which-key: plugin/which-key.lua
-- Plugins load after this file, so require() them inside the functions.

local map = vim.keymap.set

-- Diagnostic
map("n", "gl", function() vim.diagnostic.open_float({ scope = "line" }) end, { desc = "Diagnostic: Show line diagnostics" })

-- Telescope
map("n", "<leader>ff", function() require("telescope.builtin").find_files() end, { desc = "Telescope: Find files" })

-- Terminal
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Terminal: Leave terminal mode" })

-- ToggleTerm
map("n", "<leader>tt", "<cmd>ToggleTerm<cr>", { desc = "ToggleTerm: Toggle terminal" })

-- NvimTree
local function tree(fn, opts)
  return function() require("nvim-tree.api").tree[fn](opts) end
end
map("n", "<leader>ee", tree("toggle", { focus = true }), { desc = "NvimTree: Toggle tree" })
map("n", "<leader>ef", tree("toggle", { find_file = true, focus = true }), { desc = "NvimTree: Toggle on current file" })
map("n", "<leader>ec", tree("collapse_all", { keep_buffers = true }), { desc = "NvimTree: Collapse tree (keep open buffers)" })
map("n", "<leader>er", tree("reload"), { desc = "NvimTree: Refresh tree" })

-- Noice
map("n", "<leader>nd", function() require("noice").cmd("dismiss") end, { desc = "Noice: Dismiss message" })

-- Maximize
map("n", "<leader>m", function() require("maximize").toggle() end, { desc = "Maximize: Toggle maximize" })

-- CodeRunner
map("n", "<leader>rr", function() require("code_runner").run_code() end, { desc = "CodeRunner: Run code (project or file)" })
map("n", "<leader>rf", function() require("code_runner").run_filetype() end, { desc = "CodeRunner: Run file" })
map("n", "<leader>rp", function() require("code_runner").run_project() end, { desc = "CodeRunner: Run project" })
map("n", "<leader>rc", function() require("code_runner").run_close() end, { desc = "CodeRunner: Close runner" })
map("n", "<leader>crf", function()
  local ft = vim.bo.filetype
  -- get_filetype_command() would execute a command defined as a function
  if type(require("code_runner.options").get().filetype[ft]) == "function" then
    return vim.notify("Run command for " .. ft .. " is computed when it runs")
  end
  local cmd = require("code_runner").get_filetype_command()
  vim.notify(cmd ~= "" and cmd or "No run command for this filetype")
end, { desc = "CodeRunner: Show command for this filetype" })
map("n", "<leader>crp", function()
  vim.notify(require("code_runner").get_project_command() or "No run command for this project")
end, { desc = "CodeRunner: Show command for this project" })

-- Iron (REPL)
local function iron(fn, ...)
  local n, args = select("#", ...), { ... }
  return function() require("iron.core")[fn](unpack(args, 1, n)) end
end
map("n", "<leader>sr", function() require("iron.core").focus_on(vim.bo.filetype) end, { desc = "Iron: Open/Focus REPL" })
map("n", "<leader>sc", iron("run_motion", "send_motion"), { desc = "Iron: Send motion" })
map("x", "<leader>sc", iron("visual_send"), { desc = "Iron: Send selection" })
map("n", "<leader>sl", iron("send_line"), { desc = "Iron: Send line" })
map("n", "<leader>sp", iron("send_paragraph"), { desc = "Iron: Send paragraph" })
map("n", "<leader>sf", iron("send_file"), { desc = "Iron: Send file" })
map("n", "<leader>s<cr>", iron("send", nil, "\r"), { desc = "Iron: Send Enter" })
map("n", "<leader>si", iron("send", nil, "\3"), { desc = "Iron: Interrupt" })
map("n", "<leader>sk", iron("send", nil, "\12"), { desc = "Iron: Clear" })
map("n", "<leader>sh", iron("hide_repl"), { desc = "Iron: Hide REPL" })
map("n", "<leader>sq", iron("close_repl"), { desc = "Iron: Quit REPL" })

-- LSP: only in buffers with a language server attached
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
  callback = function(ev)
    local function lmap(mode, lhs, rhs, desc)
      map(mode, lhs, rhs, { buf = ev.buf, desc = "LSP: " .. desc })
    end

    lmap("n", "gd", "<cmd>Telescope lsp_definitions<cr>", "Definitions")
    lmap("n", "gD", vim.lsp.buf.declaration, "Declaration")
    lmap("n", "K", vim.lsp.buf.hover, "Hover docs")

    -- Built-in gr* keys, shown in Telescope. grn (rename), gra (code action),
    -- grx (codelens) and gO (symbols) are used as they are.
    lmap("n", "grr", "<cmd>Telescope lsp_references<cr>", "References")
    lmap("n", "gri", "<cmd>Telescope lsp_implementations<cr>", "Implementations")
    lmap("n", "grt", "<cmd>Telescope lsp_type_definitions<cr>", "Type definitions")

    lmap({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code actions")
    lmap("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    lmap("n", "<leader>rs", "<cmd>lsp restart<cr>", "Restart server")
    lmap("n", "<leader>d", vim.diagnostic.open_float, "Line diagnostics")
    lmap("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<cr>", "Buffer diagnostics")
  end,
})
