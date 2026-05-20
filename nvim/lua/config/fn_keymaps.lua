local M = {}

function M.active_to_tab()
   local current_buf = vim.api.nvim_get_current_buf()
   vim.cmd('tabnew')
   vim.api.nvim_set_current_buf(current_buf)
   vim.cmd('tabprevious')
   vim.cmd('close')
   vim.cmd('tabnext')
end

function M.create_vsplit()
   vim.cmd('vsplit')
   vim.cmd(':resize = 50')
end

-- ===== SESSIONS =====
function M.ShowAllBuffers()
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

function M.ShowEmptyBuffers()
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

function M.save_sessions()
  vim.cmd('wa!')
  vim.cmd('mksession! session-config.vim')
  vim.notify('Session sauvegardée', vim.log.levels.INFO)
  M.ShowAllBuffers()
  M.ShowEmptyBuffers()
end

-- function M.toggle_help_popup()
--   local word = vim.fn.expand("<cword>")
--   vim.notify("🔍 Word détecté: " .. (word or "VIDE"), vim.log.levels.INFO)
--
--   if not word or word == "" then
--     vim.notify("❌ Aucun mot sous le curseur", vim.log.levels.WARN)
--     return
--   end
--
--   local ok, result = pcall(function()
--     vim.cmd("help " .. word)
--     local buf = vim.api.nvim_get_current_buf()
--     local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
--     vim.notify("✅ Help chargé: " .. #lines .. " lignes", vim.log.levels.DEBUG)
--     return lines
--   end)
--
--   if not ok then
--     vim.notify("❌ Aide non trouvée pour: " .. word, vim.log.levels.WARN)
--     return
--   end
--
--   vim.notify("📝 Création du buffer popup...", vim.log.levels.DEBUG)
--   local buf = vim.api.nvim_create_buf(false, true)
--   vim.api.nvim_buf_set_lines(buf, 0, -1, false, result)
--   vim.bo[buf].modifiable = false
--
--   local height = math.min(#result, 20)
--   local width = 100
--   vim.notify("📏 Popup: " .. height .. "x" .. width, vim.log.levels.DEBUG)
--
--   local opts = {
--     relative = 'editor',
--     width = width,
--     height = height,
--     col = math.floor((vim.o.columns - width) / 2),
--     row = math.floor((vim.o.lines - height) / 2),
--     style = 'minimal',
--     border = 'rounded',
--     title = ' Help: ' .. (word or "?") .. ' ',
--     title_pos = 'center',
--   }

  -- local win = vim.api.nvim_open_win(buf, true, opts)
--   vim.keymap.set('n', 'q', ':close<CR>', { buffer = buf, noremap = true })
--   vim.keymap.set('n', '<Esc>', ':close<CR>', { buffer = buf, noremap = true })
--   vim.notify("✨ Popup ouvert!", vim.log.levels.INFO)
-- end

function M.open_env_type_window()
   local type = vim.fn.expand("<cword>")
   if not type or type == "" then
     vim.notify("❌ Aucun mot sous le curseur", vim.log.levels.WARN)
     return
   end
   vim.cmd(":edit ~/.config/nvim/init.lua")
   vim.notify("🚀 Config Lua ouverte", vim.log.levels.INFO)
end


-- function M.win_50()
--    vim.cmd("vertical resize " .. math.floor(vim.o.columns/2))
-- end
--
-- function M.win_30_70()
--    vim.cmd("vertical resize " .. math.floor(vim.o.columns*0.3))
-- end
--
-- function M.win_70_30()
--    vim.cmd("vertical resize " .. math.floor(vim.o.columns*0.7))
-- end
-- Messages dans fenêtre flottante
   -- map('n', 'q', { desc = 'On fermer HELP' } )
   -- vim.api.nvim_create_user_command('MessagesPop', open_messages_popup, {})
   -- map('n', '<leader>E', open_messages_popup, { desc = 'Afficher messages en popup' })
-- local function open_messages_popup()
--    local messages = vim.fn.execute('messages')
--    local lines = vim.split(messages, '\n')
--
--    local buf = vim.api.nvim_create_buf(false, true)
--    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
--    vim.bo[buf].modifiable = false
--
--    local height = math.min(#lines, 20)
--    local width = 100
--    local opts = {
--       relative = 'editor',
--       width = width,
--       height = height,
--       col = math.floor((vim.o.columns - width) / 2),
--       row = math.floor((vim.o.lines - height) / 2),
--       style = 'minimal',
--       border = 'rounded',
--       title = ' Messages ',
--       title_pos = 'center',
--    }
--
--    local win = vim.api.nvim_open_win(buf, true, opts)
--    vim.keymap.set('n', 'q', ':close<CR>', { buffer = buf, noremap = true })
--    vim.keymap.set('n', '<Esc>', ':close<CR>', { buffer = buf, noremap = true })
-- end

return M
