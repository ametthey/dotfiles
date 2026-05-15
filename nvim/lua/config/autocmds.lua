-- Apply highlighting when a buffer enters the window
-- vim.api.nvim_create_autocmd("BufWritePre", {
--   pattern = "*",
--   group = vim.api.nvim_create_augroup("autocom", { clear = true }),
--   desc = "Your description",
--   command = "%s/\\s\\+$//e",  -- you have to double escape here the `\` char here or use double brackets where you don't need to escape
--   -- command = [[%s/\s\+$//e]]
--   -- callback = function()
--   --   vim.cmd([[%s/\s\+$//e]])
--   -- end,
-- })
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = { "*" },
    callback = function()
        vim.cmd([[%s/\s\+$//e]])
        vim.notify("Espaces en fin de ligne supprimés", vim.log.levels.INFO)
    end,
})
