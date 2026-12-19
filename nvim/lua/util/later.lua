-- During startup, hold fn back until the first screen is up, so slow setup does
-- not delay it. After startup, run fn right away.
return function(fn)
  if vim.v.vim_did_enter == 1 then
    return fn()
  end
  vim.api.nvim_create_autocmd("VimEnter", {
    once = true,
    callback = function() vim.schedule(fn) end,
  })
end
