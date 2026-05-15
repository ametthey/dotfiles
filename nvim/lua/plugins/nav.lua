return {
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("oil").setup({
        -- columns = {
          -- "icons",
          -- "permissions",
          -- "size",
          -- "mtime",
        -- },
        delete_to_trash = false,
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
      vim.env.FZF_DEFAULT_OPTS ="--bind 'alt-a:abort' --header='Press CTRL-R to reload'"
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

      -- Commande personnalisée qui utilise le layout
      vim.api.nvim_create_user_command('FilC', function()
        local opts = vim.fn'fzf#vim#with_preview'()
        opts = vim.tbl_extend('force', opts, {
          window = { width = 0.9, height = 0.9, border = 'rounded' },
          ['--with-nth'] = '1.2',
          ['--delimiter'] = '\t',
          ['--nth'] = '1',
          ['--preview'] = 'echo ${1}',
          ['--layout'] = 'reverse',
          ['--info'] = 'inline',
          ['--header'] = 'header',
        })
        vim.fn['fzf#vim#commands'](opts)
      end, {})

      -- Custom: affiche l'historique des commandes avec FZF
      local function get_commands()
        local hist_num = vim.fn.histnr("cmd")
        local lines = {}
        for i = 1, hist_num do
          table.insert(lines, vim.fn.histget("cmd", i))
        end
        return lines
      end

      local function toggle_cmd()
        local commands = get_commands()
        if #commands == 0 then
          vim.notify('Aucune commande dans l\'historique', vim.log.levels.WARN)
          return
        end
        vim.fn['fzf#run'](vim.fn['fzf#vim#with_preview']({
          source = 'ls',
          sink = ':e',
          opts = "--layout=reverse --info=inline " ..
                 "--border --padding 1,2 " ..
                 "--preview 'Voici le fichier' " ..
                 "--color 'preview-fg:NvimLightYellow'",
          window = { width = 0.8, height = 0.9 },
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
          window = { width = 0.8, height = 0.8, border = 'rounded' },
        }))
      end

      vim.keymap.set('n', 'g0', toggle_toc, { desc = 'Afficher table des matières (.txt)' })
      vim.keymap.set('n', 'g9', toggle_cmd, { desc = 'Afficher les commandes' })

    end,
  },
  {
    'gfanto/fzf-lsp.nvim',
    lazy = false,
    dependencies = {
     'nvim-lua/plenary.nvim'
    },
    config = function()
      local fzf_lsp = require("fzf_lsp")
    end,
  },
}
