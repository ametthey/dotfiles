-- Leader défini avant tout plugin
vim.g.mapleader = ","

local map = vim.keymap.set

-- ===== MODE INSERTION =====
map('i', 'jj', '<Esc>', { desc = 'Quitter mode insertion' })
map('i', '<leader>b', 'console.log("");<Left><Left><Left>', { desc = 'Insérer console.log' })
map('i', '<leader>n', 'nnoremap <leader>', { desc = 'Insérer nnoremap leader' })
map('i', '<leader>c', 'class=""<Left>', { desc = 'Insérer class=""' })
map('i', '<leader>mount', 'onMounted(() => {})<Left><Left>', { desc = 'Insérer onMounted' })

-- ===== MODE NORMAL - BASICS =====
map('n', 'ZZ', ':q<CR>', { desc = 'Quitter l\'éditeur' })

-- ===== MODE NORMAL - NAVIGATION FENÊTRES =====
map('n', '<leader>wl', '<C-W><C-H>', { desc = 'Focus fenêtre gauche' })
map('n', '<leader>wr', '<C-W><C-L>', { desc = 'Focus fenêtre droite' })
map('n', '<leader>wb', '<C-W><C-J>', { desc = 'Focus fenêtre bas' })
map('n', '<leader>wt', '<C-W><C-K>', { desc = 'Focus fenêtre haut' })
map('n', '<leader>wtr', '<C-W>L', { desc = 'Déplacer fenêtre à droite' })
map('n', '<leader>wtl', '<C-W>H', { desc = 'Déplacer fenêtre à gauche' })
map('n', '<leader>wtb', '<C-W>J', { desc = 'Déplacer fenêtre en bas' })
map('n', '<leader>wtt', '<C-W>K', { desc = 'Déplacer fenêtre en haut' })
map('n', '<leader>wf', '40<C-W>>', { desc = 'Élargir fenêtre (40 colonnes)' })
map('n', '<leader>w>', '10<C-W>>', { desc = 'Élargir fenêtre (+10 colonnes)' })
map('n', '<leader>w<', '10<C-W><', { desc = 'Rétrécir fenêtre (-10 colonnes)' })
map('n', '<leader>ww', function()
  local current_buf = vim.api.nvim_get_current_buf()
  vim.cmd('tabnew')
  vim.api.nvim_set_current_buf(current_buf)
  vim.cmd('tabprevious')
  vim.cmd('close')
  vim.cmd('tabnext')
end , { noremap = true, silent = true, desc = 'Buffer dans nouvel onglet' })

-- ===== MODE NORMAL - OIL (EXPLORATEUR) =====
map('n', '<leader>vv', ':splitright<CR> :Oil<CR>', { desc = 'Oil en vsplit à gauche' })

-- ===== MODE NORMAL - ÉDITION / FORMATAGE =====
-- map('n', '<leader>lp', [[:.s/\[/[\r/ | s/\]/\r]/ | s/, /,\r/g<CR>]], { desc = 'Exploser tableau sur plusieurs lignes' })
-- map('n', '<leader>lm', [[:.s/, /,\r/g<CR>]], { desc = 'Sauter ligne après virgule' })
-- map('n', '<leader>lg', [[:%s/"/'/g<CR>]], { desc = 'Remplacer " par \' (fichier)' })
-- map('n', '<leader>lf', [[:%s/'/"/g<CR>]], { desc = 'Remplacer \' par " (fichier)' })
-- map('n', '<leader>lj', [[:.s/"/'/g<CR>]], { desc = 'Remplacer " par \' (ligne)' })
-- map('n', '<leader>lk', [[:.s/'/"/g<CR>]], { desc = 'Remplacer \' par " (ligne)' })
map('n', '<leader>y', '"+y', { desc = 'Copier dans presse-papier système' })

-- ===== MODE NORMAL - RECHERCHE =====
map('n', '<leader>ha', ':set hlsearch<CR>', { desc = 'Activer surbrillance recherche' })
map('n', '<leader>hn', ':set nohlsearch<CR>', { desc = 'Désactiver surbrillance recherche' })

-- ===== MODE NORMAL - TERMINAL =====
map('t', '<Esc>', '<C-\\><C-N>', { desc = 'Quitter mode terminal' })
map('n', '<leader>tv', ':vsplit | terminal<CR>i', { desc = 'Terminal en vsplit' })
map('n', '<leader>tt', ':tabnew | terminal<CR>i', { desc = 'Terminal dans nouvel onglet' })
map('n', '<leader>ts', '<C-W>L', { desc = 'Déplacer terminal à droite' })

-- ===== MODE NORMAL - PLUGINS =====
map('n', '<leader>pi', ':Lazy sync<CR>', { desc = 'Lazy sync (install + update + clean)' })
map('n', '<leader>pu', ':Lazy clean<CR>', { desc = 'Lazy clean (supprimer non listés)' })
map('n', '<leader>rts', ':TabooRename conf|serve<CR>', { desc = 'Renommer onglet conf|serve' })
map('n', '<leader>rtv', ':TabooRename vim<CR>', { desc = 'Renommer onglet vim' })

-- ===== MODE NORMAL - LSP / DIAGNOSTICS =====
map('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Afficher diagnostic flottant' })
map('n', '<leader>r', vim.diagnostic.setloclist, { desc = 'Ouvrir liste diagnostics' })
map('n', '<leader>rr', vim.lsp.buf.hover, { desc = 'Afficher hover info' })
map('n', '<leader>en', function() vim.diagnostic.jump({ count = 1 }) end, { desc = 'Diagnostic suivant' })
map('n', '<leader>ep', function() vim.diagnostic.jump({ count = -1 }) end, { desc = 'Diagnostic précédent' })
map('n', 'gf', vim.lsp.buf.definition, { desc = 'Aller à la définition' })
map('n', 'gr', vim.lsp.buf.references, { desc = 'Afficher les références' })
map('n', 'gw' , vim.lsp.buf.workspace_diagnostics, { desc = 'Diagnostics du workspace' })
map('n', 'gS' , vim.diagnostic.show, { desc = 'show' })

-- ===== MODE NORMAL - CONFIG =====
local function reload_config()
  local modules = {
    "config.options",
    "config.keymaps",
    "config.lazy",
    "config.autocmds",
    "config.log",
    "plugins.claude",
    "plugins.cmp",
   'plugins.editor',
   'plugins.git',
   'plugins.keyhelper',
   'plugins.lsp',
   'plugins.lualine',
   'plugins.nav',
   'plugins.tools',
   'plugins.treesitter',
   'plugins.ui',
  }

  for _, module in ipairs(modules) do
    package.loaded[module] = nil
  end

  local ok, err = pcall(function()
    require("config.options")
    require("config.keymaps")
    require("config.autocmds")
    require("config.log")
    require("plugins.claude")
    require("plugins.cmp")
   require('plugins.editor')
   require('plugins.git')
   require('plugins.keyhelper')
   require('plugins.lsp')
   require('plugins.lualine')
   require('plugins.nav')
   require('plugins.tools')
   require('plugins.treesitter')
   require('plugins.ui')
  end)

  if ok then
    vim.notify("✓ Config rechargée", vim.log.levels.DEBUG)
  else
    vim.notify("✗ Erreur: " .. tostring(err), vim.log.levels.ERROR)
  end
end

map('n', '<leader>s', reload_config, { desc = 'Recharger la config complète' })
map('n', '<leader>lv', ':tabnew ~/.config/nvim/init.lua<CR>', { desc = 'Ouvrir init.lua' })
map('n', '<leader>ll', ':tabnew ~/.config/nvim/lua/plugins/lsp.lua<CR>', { desc = 'Ouvrir lsp.lua' })
map('n', '<leader>lo', ':tabnew ~/.config/nvim/lua/config/options.lua<CR>', { desc = 'Ouvrir options.lua' })
map('n', '<leader>loh', ':tabnew ~/.config/nvim/lua/config/options.lua<CR><cmd>10<CR>', { desc = 'Ouvrir options.lua à la ligne 10' })
map('n', '<leader>lb', ':tabnew ~/bash_custom/.bash_aliases<CR>', { desc = 'Ouvrir .bash_aliases' })
map('n', '<leader>lw', ':tabnew /home/amett/c/Users/amett/.wezterm.lua<CR>', { desc = 'Ouvrir wezterm.lua' })
map('n', '<leader>lm', 'cd /home/amett/c/Users/amett/.config/.wezterm<CR>', { desc = 'Ouvrir les modules wezterm' })

-- ===== MODE NORMAL - BUFFERS =====
map('n', '<leader>bo', ':%bd|e#|bd#<CR>', { desc = 'Fermer tous les buffers sauf actif' })

-- ===== SESSIONS =====
local function ShowAllBuffers()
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

local function ShowEmptyBuffers()
  local buffers = vim.api.nvim_list_bufs()
  for _, buf in ipairs(buffers) do
    if vim.api.nvim_buf_is_loaded(buf) then
      local name = vim.api.nvim_buf_get_name(buf)
      local line_count = vim.api.nvim_buf_line_count(buf)
      if name == "" and line_count == 1 then
        print(string.format("Buffer vide %d", buf))
      end
    end
  end
end

map('n', '<F2>', function()
  vim.cmd('wa!')
  vim.cmd('mksession! session-config.vim')
  vim.notify('Session sauvegardée', vim.log.levels.INFO)
  ShowAllBuffers()
  ShowEmptyBuffers()
end, { desc = 'Sauvegarder session' })

-- ===== MODE NORMAL - LOGGING =====
local log = require("config.log")
map('n', '<leader>zg', function() log.show_log() end, { desc = 'Afficher fichier log' })
-- map('n', '<leader>lc', function() log.clear_log() end, { desc = 'Vider le fichier log' })

-- ===== MODE NORMAL - FZF COMMANDS =====
map('n', '<leader>f',  ':GFiles<CR>')
map('n', '<leader>ff', ':Files<CR>')
map('n', '<leader>fb', ':Buffers<CR>')
map('n', '<leader>fa', ':Ag<CR>')
map('n', '<leader>fr', ':Rg<CR>')
map('n', '<leader>fc', ':Commands', { desc = 'FZF Commands' })

-- wk.add({
--   -- Leader key groups with icons
--   { "<leader>wa", group = "󰗎 AI/Claude", icon = "󰗎" },
--   { "<leader>we", group = "  LSP/Diags", icon = "" },
--   { "<leader>wf", group = "  Fuzzy Find", icon = "" },
--   { "<leader>wl", group = "  Lang/Formatage", icon = "" },
--   { "<leader>wm", group = "📍 Marques", icon = "📍" },
--   { "<leader>wo", group = "  Oil Explorer", icon = "" },
--   { "<leader>wp", group = "  Plugins", icon = "" },
--   { "<leader>wr", group = "  Rename/Refactor", icon = "" },
--   { "<leader>wt", group = "  Terminal", icon = "" },
--   { "<leader>ww", group = "  Windows/Splits", icon = "" },
--   { "<leader>wh", group = " Search Highlight", icon = "" },
--   { "<leader>wy", group = "  Copy/Paste", icon = "" },
--   { "<leader>wb", group = "  Buffers", icon = "" },
--   { "<leader>w?", group = " Keymaps Help", icon = "" },
-- })











-- ===== COMMANDS =====
vim.api.nvim_create_user_command('Mes', function()
  vim.cmd('redir @a')
  vim.cmd('silent messages')
  vim.cmd('redir END')
  vim.fn.setreg('a', vim.fn.getreg('a'))
  local messages = vim.fn.getreg('a')
  vim.notify(messages, vim.log.levels.INFO)
end, {})

-- ===== HELP  =====
vim.keymap.set("n", "<leader>h", function()
   vim.cmd("help " .. vim.fn.expand("<cword>"))
end, { desc = "Help for word under cursor" })
