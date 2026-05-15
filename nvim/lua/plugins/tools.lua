return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 30,
        direction = "tab",
      })
      local map = vim.keymap.set
      map('n', '<leader>to', ':ToggleTerm<CR>')
      map('n', '<leader>too', '<Cmd>exe v:count1 . "ToggleTerm"<CR>')
    end,
  },
  {
    "chentoast/marks.nvim",
    event = "BufReadPre",
    config = function()
      require("marks").setup({
        mappings = {
          delete_line = "<leader>md",
          delete_buf = "<leader>mD",
          next = "<leader>mn",
          prev = "<leader>mp",
        }
      })
      -- local map = vim.keymap.set
      -- map('n', '<leader>mn', 'm]', { desc = "Marque suivante" })
      -- map('n', '<leader>mp', 'm[', { desc = "Marque précédente" })
    end,
  },
  "stevearc/conform.nvim",
    optional = true,
    ---@module "conform"
    ---@type conform.FormatOpts
    opts = {
      formatters_by_ft = {
        -- * matches all filetypes
        ["*"] = { "trim_whitespace" },
    },
  },
}
