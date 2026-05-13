return {
  -- Explorateur de fichiers
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("oil").setup({
        keymaps = {
          ["s"] = { "actions.select", opts = { vertical = true }, desc = "Ouvrir en vsplit" },
          ["W"] = {
            callback = function()
              local oil = require("oil")
              local entry = oil.get_cursor_entry()
              if not entry then return end
              local path = oil.get_current_dir() .. entry.name
              local win_path = vim.fn.system("wslpath -w " .. vim.fn.shellescape(path)):gsub("\n", "")
              vim.fn.jobstart({ "explorer.exe", "/select," .. win_path }, { detach = true })
            end,
            desc = "Ouvrir dans l'explorateur Windows",
          },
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
    build = function() vim.fn.call("fzf#install", {}) end,
  },
  {
    "junegunn/fzf.vim",
    config = function()
      vim.env.FZF_DEFAULT_OPTS = "--bind alt-a:abort"
      vim.g.fzf_action = {
        ["alt-t"] = "tab split",
        ["alt-s"] = "split",
        ["alt-v"] = "vsplit",
      }
      vim.g.fzf_layout = { window = { width = 0.7, height = 0.7 } }
      vim.g.fzf_colors = {
        fg      = { "fg", "Normal" },
        bg      = { "bg", "Normal" },
        query   = { "fg", "Normal" },
        hl      = { "fg", "Comment" },
        ["fg+"] = { "fg", "CursorLine", "CursorColumn", "Normal" },
        ["bg+"] = { "bg", "CursorLine", "CursorColumn" },
        ["hl+"] = { "fg", "Statement" },
        info    = { "fg", "PreProc" },
        border  = { "fg", "Ignore" },
        prompt  = { "fg", "Conditional" },
        pointer = { "fg", "Exception" },
        marker  = { "fg", "Keyword" },
        spinner = { "fg", "Label" },
        header  = { "fg", "Comment" },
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
