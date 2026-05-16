-- Leader défini avant tout plugin
vim.g.mapleader = ","

local map = vim.keymap.set

-- Mode insertion
map('i', 'jj', '<Esc>')
map('n', 'ZZ', ':q<CR>')
map('n', '<leader>s', function()
  vim.cmd('luafile %')
  vim.notify('Config rechargée', vim.log.levels.INFO)
end)

-- Navigation fenêtres
map('n', '<leader>wl', '<C-W><C-H>')
map('n', '<leader>wr', '<C-W><C-L>')
map('n', '<leader>wb', '<C-W><C-J>')
map('n', '<leader>wt', '<C-W><C-K>')
map('n', '<leader>wtr', '<C-W>L')
map('n', '<leader>wtl', '<C-W>H')
map('n', '<leader>wtb', '<C-W>J')
map('n', '<leader>wtt', '<C-W>K')
map('n', '<leader>wf', '40<C-W>>')
map('n', '<leader>w>', '10<C-W>>')
map('n', '<leader>w<', '10<C-W><')
map('n', '<leader>ww', function()
  local current_buf = vim.api.nvim_get_current_buf()
  vim.cmd('tabnew')
  vim.api.nvim_set_current_buf(current_buf)
  vim.cmd('tabprevious')
  vim.cmd('close')
  vim.cmd('tabnext')
end , { noremap = true, silent = true })

-- Recherche
map('n', '<leader>ha', ':set hlsearch<CR>')
map('n', '<leader>hn', ':set nohlsearch<CR>')

-- Formattage
-- Explose un tableau [a, b] → [ + chaque élément sur sa ligne + ]
map('n', '<leader>lp', [[:.s/\[/[\r/ | s/\]/\r]/ | s/, /,\r/g<CR>]])
-- Remplace chaque ,  (virgule + espace) par , suivi d'un saut de ligne, sur la ligne courante (.).
map('n', '<leader>lm', [[:.s/, /,\r/g<CR>]])
-- Remplace tous les guillemets doubles " par des guillemets simples ', dans tout le fichier (%).
map('n', '<leader>lg', [[:%s/"/'/g<CR>]])
-- Remplace tous les guillemets simples " par des guillemets double ', dans tout le fichier (%).
map('n', '<leader>lf', [[:%s/'/"/g<CR>]])
-- Remplace tous les guillemets doubles " par des guillemets simples ', sur la ligne courante (.),
map('n', '<leader>lj', [[:.s/"/'/g<CR>]])
-- Remplace tous les guillemets simples " par des guillemets double ', sur la ligne courange (.)
map('n', '<leader>lk', [[:.s/'/"/g<CR>]])

-- Terminal
map('t', '<Esc>', '<C-\\><C-N>')
map('n', '<leader>tv', ':vsplit | terminal<CR>i')
map('n', '<leader>tt', ':tabnew | terminal<CR>i')
map('n', '<leader>ts', '<C-W>L')

-- Presse-papier système
map('n', '<leader>y', '"+y')

-- Oil (explorateur de fichiers)
map('n', '<leader>vv', ':splitright<CR> :Oil<CR>', { desc = 'Oil en vsplit à gauche' })

-- Ouvrir configs
map('n', '<leader>lw', ':tabnew /mnt/c/Users/amett/.wezterm.lua<CR>')
map('n', '<leader>lv', ':tabnew ~/.config/nvim/init.lua<CR>')
map('n', '<leader>ll', ':tabnew ~/.config/nvim/lua/plugins/lsp.lua<CR>')
map('n', '<leader>lb', ':tabnew ~/bash_custom/.bash_aliases<CR>')
map('n', '<leader>lf', ':tabnew ~/.config/nvim/lua/config/options.lua<CR>')

-- Buffers
map('n', '<leader>bo', ':%bd|e#|bd#<CR>', { desc = 'Fermer tous les buffers sauf l\'actif' })

-- Lazy (remplace :PlugInstall / :PlugClean)
map('n', '<leader>pi', ':Lazy sync<CR>')
map('n', '<leader>pu', ':Lazy clean<CR>')

-- Taboo
map('n', '<leader>rts', ':TabooRename conf|serve<CR>')
map('n', '<leader>rtv', ':TabooRename vim<CR>')

-- Snippets insert mode (anciens inoremap <leader>...)
map('i', '<leader>b', 'console.log("");<Left><Left><Left>')
map('i', '<leader>n', 'nnoremap <leader>')
map('i', '<leader>c', 'class=""<Left>')
map('i', '<leader>mount', 'onMounted(() => {})<Left><Left>')


-- LSP
map('n', '<leader>e', vim.diagnostic.open_float)
map('n', '<leader>r', vim.diagnostic.setloclist)
map('n', '<leader>rr', vim.lsp.buf.hover)
map('n', '<leader>en', function() vim.diagnostic.jump({ count = 1 }) end)
map('n', '<leader>ep', function() vim.diagnostic.jump({ count = -1 }) end)
map('n', 'gf', vim.lsp.buf.definition)
map('n', 'gr', vim.lsp.buf.references)
map('n', 'gw' , vim.lsp.buf.workspace_diagnostics)

-- CMP & LSP Help — Fenêtre popup interactive
map('n', '<leader>?c', function()
  require("config.cmp_help").show()
end, { desc = 'Afficher l\'aide CMP & LSP' })

function ShowAllBuffers()
  local lines = {}
  local buffers = vim.api.nvim_list_bufs()
  for _, buf in ipairs(buffers) do
    if vim.api.nvim_buf_is_loaded(buf) then
      local name = vim.api.nvim_buf_get_name(buf)
      local modified = vim.api.nvim_get_option_value("modified", {buf = buf}) and "✎" or " "
      local readonly = vim.api.nvim_get_option_value("readonly", {buf = buf}) and "🔒" or " "
      table.insert(lines, string.format("Buffer %d: %s %s %s", buf, modified, readonly, name))
    end
  end
  vim.notify(table.concat(lines, "\n"), vim.log.levels.INFO)
end

function ShowEmptyBuffers()
  local buffers = vim.api.nvim_list_bufs()
  for _, buf in ipairs(buffers) do
    if vim.api.nvim_buf_is_loaded(buf) then
      local name = vim.api.nvim_buf_get_name(buf)
      local line_count = vim.api.nvim_buf_line_count(buf)
      -- Buffer vide = sans nom et une seule ligne (vide)
      if name == "" and line_count == 1 then
        print(string.format("Buffer vide %d", buf))
      end
    end
  end
end

-- Sessions
map('n', '<F2>', function()
  -- pcall(vim.cmd, 'wa!')
  vim.cmd('wa!')
  vim.cmd('mksession! session-config.vim')
  vim.notify('Session sauvegardée', vim.log.levels.INFO)
  ShowAllBuffers()
  ShowEmptyBuffers()
end, { desc = 'Sauvegarder session' })
