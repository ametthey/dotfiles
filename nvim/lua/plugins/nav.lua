return {
  {
 "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("oil").setup({
        delete_to_trash = false,
        keymaps = {
          ["s"] = { "actions.select", opts = { vertical = true }, desc = "Ouvrir en vsplit" },
        },
        use_default_keymaps = true,
      })
      vim.keymap.set('n', '-', ':Oil<CR>')
      vim.keymap.set('n', '<leader>-', ':tabnew<CR> :Oil<CR>')
      vim.keymap.set('n', '<leader>o', ':vsplit<CR> :Oil<CR>')
      vim.keymap.set('n', '<leader>pp', function()
        vim.opt.path:append('~/.config/nvim/')
        vim.cmd('Oil ~/.config/nvim')
      end)
    end,
  },

  -- Recherche floue
  {
    "junegunn/fzf",
    dependencies = { 'junegunn/fzf.vim' },
    build = function() vim.fn.call("fzf#install", {}) end,
  },
  {
    "junegunn/fzf.vim",
    config = function()
    -- local darkColors = {
    --       none = {'none', 'none'},
    --       base02 = {'#073642',23},
    --       red = {'#dc322f',203},
    --       green = {'#859900',142},
    --       yellow = {'#b58900',178},
    --       blue = {'#268bd2',38},
    --       magenta = {'#d33682',169},
    --       cyan = {'#2aa198',37},
    --       base2 = {'#eee8d5',230},
    --       base03 = {'#002b36',23},
    --       back = {'#002b36',23},
    --       orange = {'#cb4b16',166},
    --       base01 = {'#586e75',102},
    --       base00 = {'#657b83',103},
    --       base0 = {'#839496',145},
    --       violet = {'#6c71c4',104},
    --       base1 = {'#93a1a1',145},
    --       base3 = {'#fdf6e3',231},
    --       err_bg = {'#fdf6e3',231}
    --    }
      vim.env.FZF_DEFAULT_OPTS ="--bind 'alt-a:abort' "
      vim.g.fzf_action = {
        ["alt-t"] = "tab split",
        ["alt-s"] = "split",
        ["alt-v"] = "vsplit",
      }
      vim.g.fzf_layout = { window = { width = 0.8, height = 0.8 } }

      vim.g.fzf_colors = {
        [ 'fg' ] = {'CurSearch','fg'},
        [ 'bg' ] = { 'bg', 'Normal' },
        [ 'query' ] = { 'fg', 'Comment' },
        [ 'hl' ] = { 'fg', 'Comment' },
        [ 'fg+' ] = { 'fg', 'CursorLine', 'CursorColumn', 'Normal' },
        [ 'bg+' ] = { 'bg', 'CursorLine', 'CursorColumn' },
        [ 'hl+' ] = { 'fg', 'Statement' },
        [ 'info' ] = { 'NvimDarkGrey1', 'PreProc' },
        [ 'preview-fg' ] = { 'NvimDarkGrey1', 'PreProc' },
        [ 'preview-bg' ] = { 'NvimLightYellow', 'PreProc' },
        [ 'border' ] = { 'bg', 'Ignore' },
        [ 'prompt' ] = { 'fg', 'Conditional' },
        [ 'pointer' ] = { 'fg', 'Exception' },
        [ 'marker' ] = { 'fg', 'Keyword' },
        [ 'spinner' ] = { 'fg', 'Label' },
        [ 'header' ] = {'CurSearch'},
      }
      local map = vim.keymap.set
      map('n', '<leader>f',  ':GFiles<CR>')
      map('n', '<leader>ff', ':Files<CR>')
      map('n', '<leader>fb', ':Buffers<CR>')
      map('n', '<leader>fa', ':Ag<CR>')
      map('n', '<leader>fr', ':Rg<CR>')
    end,
  },
}
