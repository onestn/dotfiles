-- All keymaps live here. Group names shown by which-key: plugin/which-key.lua
-- Plugins load after this file, so require() them inside the functions.

local map = vim.keymap.set

-- Diagnostic
map("n", "gl", function() vim.diagnostic.open_float({ scope = "line" }) end, { desc = "Diagnostic: Show line diagnostics" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Window: Left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window: Down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window: Up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window: Right" })

-- Telescope
map("n", "<leader>ff", function() require("telescope.builtin").find_files() end, { desc = "Telescope: Find files" })
map("n", "<leader>fg", function() require("telescope.builtin").live_grep() end, { desc = "Telescope: Find text" })
map("n", "<leader>fb", function() require("telescope.builtin").buffers() end, { desc = "Telescope: Find buffers" })
map("n", "<leader>fr", function() require("telescope.builtin").oldfiles() end, { desc = "Telescope: Recent files" })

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

-- Tests: a test under the cursor, or everything
map("n", "<leader>rt", function() require("util.test").nearest() end, { desc = "Test: Run test under cursor" })
map("n", "<leader>rT", function() require("util.test").all() end, { desc = "Test: Run all tests" })

-- Debug
local function dap(fn, ...)
  local args = { ... }
  return function() require("dap")[fn](unpack(args)) end
end
map("n", "<leader>bb", dap("toggle_breakpoint"), { desc = "Debug: Toggle breakpoint" })
map("n", "<leader>bB", function()
  vim.ui.input({ prompt = "Break when: " }, function(cond)
    if cond and cond ~= "" then require("dap").set_breakpoint(cond) end
  end)
end, { desc = "Debug: Conditional breakpoint" })
map("n", "<leader>bc", dap("continue"), { desc = "Debug: Start/Continue" })
map("n", "<leader>bn", dap("step_over"), { desc = "Debug: Step over (next)" })
map("n", "<leader>bi", dap("step_into"), { desc = "Debug: Step into" })
map("n", "<leader>bo", dap("step_out"), { desc = "Debug: Step out" })
map("n", "<leader>bq", dap("terminate"), { desc = "Debug: Quit" })
map("n", "<leader>bv", "<cmd>DapViewToggle<cr>", { desc = "Debug: Toggle panel" })
map({ "n", "x" }, "<leader>bw", "<cmd>DapViewWatch<cr>", { desc = "Debug: Watch expression" })
map("n", "<leader>bt", function() require("util.test").debug() end, { desc = "Debug: Test under cursor" })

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
    lmap({ "n", "x" }, "<leader>cf", vim.lsp.buf.format, "Format")
    lmap("n", "<leader>ch", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
    end, "Toggle inlay hints")
    lmap("n", "<leader>fs", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", "Find symbols")
    lmap("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    lmap("n", "<leader>rs", "<cmd>lsp restart<cr>", "Restart server")
    lmap("n", "<leader>d", vim.diagnostic.open_float, "Line diagnostics")
    lmap("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<cr>", "Buffer diagnostics")

    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client.name == "rust-analyzer" then
      local function rust(lhs, args, desc)
        map("n", lhs, function() vim.cmd.RustLsp(args) end, { buf = ev.buf, desc = "Rust: " .. desc })
      end
      rust("<leader>Re", { "explainError", "current" }, "Explain error (rustc --explain)")
      rust("<leader>Rd", { "renderDiagnostic", "current" }, "Full compiler message")
      rust("<leader>Rm", "expandMacro", "Expand macro")
      rust("<leader>Ro", "openDocs", "Open docs.rs")
      rust("<leader>Rr", "runnables", "Pick something to run")
      rust("<leader>Rb", "debuggables", "Pick something to debug")
      rust("<leader>Rc", "openCargo", "Open Cargo.toml")
      rust("<leader>Rp", "parentModule", "Go to parent module")
    end
  end,
})
