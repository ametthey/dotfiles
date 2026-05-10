return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
          ensure_installed = { "lua", "vim", "vimdoc", "javascript", "typescript", "vue" },
          auto_install = true,
          highlight = { enable = true },
          indent = { enable = true },
        })
      -- require("nvim-treesitter").setup()
    end,
  },
}
