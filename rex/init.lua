-- Rex configuration
--
-- Check syntax: rex config check
-- Apply to the server: rex config reload
-- Show current key bindings: rex keymap
--
-- Add key bindings with rex.bind and remove them with rex.unbind.

-- Move across nvim windows and rex panes with Ctrl+H/J/K/L
-- nvim side: nvim/plugin/rex-navigator.lua (nvim also installs the plugin)
local data = os.getenv("XDG_DATA_HOME") or (os.getenv("HOME") .. "/.local/share")
local ok, err = pcall(function()
  dofile(data .. "/nvim/site/pack/core/opt/rex-navigator.nvim/rex/navigator.lua").setup()
end)
if not ok then
  rex.log("warn", "rex-navigator not loaded: " .. tostring(err))
end
