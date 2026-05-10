-- Apply highlighting when a buffer enters the window
vim.api.nvim_set_hl(0, "TrailingWhitespace", { bg = "darkred" })
vim.api.nvim_create_autocmd('BufWinEnter', {
  pattern = '*',
  callback = function()
    vim.fn.matchadd('TrailingWhitespace', '\\s\\+$')
  end,
})
