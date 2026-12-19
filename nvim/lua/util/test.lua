-- Run or debug tests for Rust (cargo) and Python (pytest through uv)
local M = {}

local function unsupported()
  vim.notify("No test runner for filetype: " .. vim.bo.filetype, vim.log.levels.WARN)
end

local function project_root(marker)
  return vim.fs.root(0, marker) or vim.fn.getcwd()
end

local function run(cmd, dir)
  require("toggleterm").exec(cmd, nil, nil, dir)
end

-- pytest id of the test around the cursor: path::Class::test_name
local function pytest_id()
  local names = {}
  local ok, node = pcall(function()
    vim.treesitter.get_parser(0, "python"):parse() -- get_node() needs a parsed tree
    return vim.treesitter.get_node()
  end)
  node = ok and node or nil
  while node do
    local kind = node:type()
    if kind == "function_definition" or kind == "class_definition" then
      local name = vim.treesitter.get_node_text(node:field("name")[1], 0)
      if kind == "function_definition" then
        -- only the outermost function is a test, not helpers defined inside it
        names = { name }
      else
        table.insert(names, 1, name)
      end
    end
    node = node:parent()
  end
  table.insert(names, 1, vim.api.nvim_buf_get_name(0))
  return table.concat(names, "::")
end

function M.nearest()
  local ft = vim.bo.filetype
  vim.cmd("silent! update")
  if ft == "rust" then
    vim.cmd.RustLsp("run")
  elseif ft == "python" then
    run("uv run pytest " .. vim.fn.shellescape(pytest_id()), project_root("pyproject.toml"))
  else
    unsupported()
  end
end

function M.all()
  local ft = vim.bo.filetype
  vim.cmd("silent! update")
  if ft == "rust" then
    run("cargo test", project_root("Cargo.toml"))
  elseif ft == "python" then
    run("uv run pytest", project_root("pyproject.toml"))
  else
    unsupported()
  end
end

function M.debug()
  local ft = vim.bo.filetype
  vim.cmd("silent! update")
  if ft == "rust" then
    vim.cmd.RustLsp("debug")
  elseif ft == "python" then
    require("dap-python").test_method()
  else
    unsupported()
  end
end

return M
