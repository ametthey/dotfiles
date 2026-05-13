return {
  {
    "tpope/vim-fugitive",
    lazy = false,
    keys = {
      { "<leader>gs", ":Git<CR>", desc = "Git status" },
      { "<leader>gc", ":Git commit<CR>", desc = "Git commit" },
      { "<leader>gp", ":Git push<CR>", desc = "Git push" },
      { "<leader>gl", ":Git pull<CR>", desc = "Git pull" },
      { "<leader>gb", ":Git blame<CR>", desc = "Git blame" },
    },
    config = function()
      vim.keymap.set("n", "<leader>gd", ":Gdiff<CR>", { noremap = true, silent = true, desc = "Git diff" })
    end,
  },
}
