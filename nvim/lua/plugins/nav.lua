return {
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("oil").setup({
        delete_to_trash = true,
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
      vim.env.FZF_DEFAULT_OPTS = "--bind alt-a:abort "
      -- vim.env.FZF_DEFAULT_COMMAND = ''

      vim.g.fzf_action = {
        ["alt-t"] = "tab split",
        ["alt-s"] = "split",
        ["alt-v"] = "vsplit",
      }

      vim.g.fzf_layout = { window = { width = 0.3, height = 0.7 } }


      -- Commande personnalisée qui utilise le layout
      -- vim.api.nvim_create_user_command('FilC', function()
      --   local opts = vim.fn['fzf#vim#with_preview']()
      --   opts = vim.tbl_extend('force', opts, {
      --     window = { width = 0.9, height = 0.9, border = 'rounded' },
      --     ['--with-nth'] = '1.2',
      --     ['--delimiter'] = '\t',
      --     ['--nth'] = '1',
      --     ['--preview'] = 'echo ${1}',
      --     ['--layout'] = 'reverse',
      --     ['--info'] = 'inline',
      --     ['--header'] = 'header',
      --   })
      --   vim.fn['fzf#vim#commands'](opts)
      -- end, {})

      -- Custom
      local function toggle_cmd()
      vim.fn['fzf#run'](vim.fn['fzf#vim#with_preview']({
        sink = function()
          vim.notify('ça fonctionne ?' ,vim.log.levels.WARN)
        end,
        options = '--preview --layout=reverse --info=default --pointer="=>" ',
        window = { width = 0.5, height = 0.6, border = 'rounded' },
        }))
      end



      -- Table des matières pour fichiers .txt
      local function toggle_toc()
        local filetype = vim.bo.filetype
        if filetype ~= 'txt' and filetype ~= 'text' and vim.fn.expand('%:e') ~= 'txt' then
          vim.notify('⚠️  Fonctionne seulement pour fichiers .txt', vim.log.levels.WARN)
          return
        end

        local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
        local toc = {}

        for i, line in ipairs(lines) do
          -- Chercher les lignes qui ressemblent à des titres
          -- Patterns: tout en majuscules (>5 chars), lignes avec ===, ---, etc.
          local is_title = false

          -- Pattern 1: Ligne tout en majuscules (au moins 5 caractères, pas que des espaces)
          if line:match('^%s*[A-Z][A-Z0-9 ]+[A-Z0-9]$') and string.len(line:gsub('%s', '')) >= 5 then
            is_title = true
          end

          -- Pattern 2: Ligne suivie d'underlines (===, ---, etc.)
          if i < #lines then
            local next_line = lines[i + 1]
            if next_line:match('^%s*[=%-]+%s*$') or next_line:match('^%s*[#]+%s*$') then
              is_title = true
            end
          end

          if is_title and line:match('%S') then
            table.insert(toc, string.format('%d: %s', i, line:gsub('^%s+', '')))
          end
        end

        if #toc == 0 then
          vim.notify('❌ Aucun titre trouvé dans le fichier', vim.log.levels.WARN)
          return
        end

        -- Utiliser FZF pour afficher la TOC
        vim.fn['fzf#run'](vim.fn['fzf#vim#with_preview']({
          source = toc,
          sink = function(line)
            local line_num = tonumber(line:match('^%d+'))
            if line_num then
              vim.api.nvim_win_set_cursor(0, { line_num, 0 })
            end
          end,
          options = '--preview "sed -n {1}p ' .. vim.fn.expand('%') .. '"',
          window = { width = 0.5, height = 0.6, border = 'rounded' },
        }))
      end

      vim.keymap.set('n', 'g0', toggle_toc, { desc = 'Afficher table des matières (.txt)' })
      vim.keymap.set('n', 'g9', toggle_cmd, { desc = 'Afficher les commandes' })

    end,
  },
}
