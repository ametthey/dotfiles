return {
  -- Thème solarized
  {
    "ishan9299/nvim-solarized-lua",
    priority = 1000,
    config = function()
      vim.g.solarized_italics = 1
      vim.g.solarized_statusline = "flat"
      vim.cmd.colorscheme("solarized-flat")
    end,
  },

  -- Barre de statut
  {
    "vim-airline/vim-airline",
    dependencies = { "vim-airline/vim-airline-themes" },
    config = function()
      vim.g.airline_powerline_fonts = 1
      vim.g.airline_theme = "solarized"
      -- vim.g.airline_section_z = ""
      vim.g["airline#extensions#tabline#enabled"] = 1
      vim.g["airline#extensions#tabline#left_alt_sep"] = "|"
      vim.g["airline#extensions#tabline#show_buffers"] = 1
      vim.g["airline#extensions#tabline#buffer_idx_mode"] = 1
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
