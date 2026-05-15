return {
  -- Thème solarized
  {
    "ishan9299/nvim-solarized-lua",
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("solarized-high")
      vim.g.solarized_italics = 1
      vim.g.solarized_diffmode = 'normal'
    end,
  },


  -- Visualisation de l'indentation
  {
    "Yggdroot/indentLine",
    config = function()
      vim.g.indentLine_char_list = { "|", "¦", "┆", "┊" }
      vim.g.indentLine_color_dark = 1
    end,
  },

  -- Icônes (requis par oil.nvim)
  "nvim-tree/nvim-web-devicons",
}
