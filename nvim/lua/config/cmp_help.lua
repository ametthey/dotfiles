-- Fenêtre popup interactive pour afficher les keymaps cmp et lsp
-- Appel: require("config.cmp_help").show()

local M = {}

M.cmp_keymaps = {
  { key = "<C-h>", desc = "Déclencher la complétion manuellement" },
  { key = "<CR>", desc = "Confirmer et insérer la sélection" },
  { key = "<C-e>", desc = "Annuler/fermer le menu cmp" },
  { key = "<C-n>", desc = "Sélectionner l'élément suivant" },
  { key = "<C-p>", desc = "Sélectionner l'élément précédent" },
  { key = "<Tab>", desc = "Expand snippet / Sauter placeholder / Fallback Tab" },
}

M.lsp_keymaps = {
  { key = "<leader>e", desc = "Afficher diagnostic LSP flottant" },
  { key = "K", desc = "Hover (doc LSP)" },
  { key = "gd", desc = "Aller à la définition" },
  { key = "gr", desc = "Références" },
  { key = "gi", desc = "Implémentations" },
  { key = "<leader>rn", desc = "Rename (LSP)" },
}

function M.show()
  -- Créer le contenu
  local lines = {
    "╔═══════════════════════════════════════════════════════════╗",
    "║           CMP & LSP KEYMAPS HELP                          ║",
    "╚═══════════════════════════════════════════════════════════╝",
    "",
    "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━",
    "📌 COMPLETION (nvim-cmp) — Mode insertion",
    "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━",
  }

  -- Ajouter les keymaps cmp
  for _, item in ipairs(M.cmp_keymaps) do
    table.insert(lines, string.format("  %-15s → %s", item.key, item.desc))
  end

  table.insert(lines, "")
  table.insert(lines, "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
  table.insert(lines, "🔍 LSP (Language Server) — Mode normal")
  table.insert(lines, "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")

  -- Ajouter les keymaps LSP
  for _, item in ipairs(M.lsp_keymaps) do
    table.insert(lines, string.format("  %-15s → %s", item.key, item.desc))
  end

  table.insert(lines, "")
  table.insert(lines, "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
  table.insert(lines, "ℹ️  Sources cmp (par priorité):")
  table.insert(lines, "   1. LSP  — Suggestions Language Server")
  table.insert(lines, "   2. Snippets — Expansions VSCode format")
  table.insert(lines, "   3. Buffer — Mots du buffer courant")
  table.insert(lines, "   4. Lazydev — APIs Neovim (vim.*, vim.lsp.*)")
  table.insert(lines, "   5. Path — Chemins de fichiers")
  table.insert(lines, "")
  table.insert(lines, "Press 'q' or '<Esc>' to close")

  -- Créer un buffer non listé
  local buf = vim.api.nvim_create_buf(false, true)

  -- Écrire les lignes
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  -- Options du buffer
  vim.api.nvim_set_option_value("modifiable", false, { buf = buf })
  vim.api.nvim_set_option_value("buftype", "nofile", { buf = buf })
  vim.api.nvim_set_option_value("filetype", "help", { buf = buf })

  -- Calculer taille fenêtre
  local width = 70
  local height = #lines + 2
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  -- Créer fenêtre flottante
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
    title = "CMP & LSP Help",
    title_pos = "center",
  })

  -- Keymaps pour fermer
  local opts = { noremap = true, silent = true, buffer = buf }
  vim.keymap.set("n", "q", "<Cmd>close<CR>", opts)
  vim.keymap.set("n", "<Esc>", "<Cmd>close<CR>", opts)

  -- Colorer (optionnel)
  vim.api.nvim_set_option_value("number", false, { win = win })
  vim.api.nvim_set_option_value("relativenumber", false, { win = win })
  vim.api.nvim_set_option_value("cursorline", false, { win = win })
end

return M
