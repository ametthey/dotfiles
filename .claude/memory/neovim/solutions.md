---
name: nvim-treesitter-solutions
description: TreeSitter fixes, keymaps, Lua functions, floating windows
metadata:
  type: reference
---

# Neovim Solutions & Tips

Solutions et astuces trouvées dans les sessions Claude Code.

## TreeSitter Issues & Fixes

### Problème : Parser not found (E5113)
**Symptôme** : Erreur `Parser could not be created for buffer X and language "vimdoc"` quand on ouvre `:help`

**Causes** :
- Parser vimdoc cassé ou incomplet
- Parsers orphelins dans le cache
- `runtimepath` ne contient pas le répertoire des queries

**Solutions** (dans cet ordre) :

1. **Réinstaller le parser vimdoc**
```vim
:TSUninstall vimdoc
:TSInstall vimdoc
```

2. **Nettoyer le cache complètement**
```bash
rm -rf ~/.local/share/nvim/site/queries/
rm -rf ~/.cache/nvim/treesitter/
```

3. **Ajouter le répertoire aux runtimepath**
Dans `options.lua` ou `init.lua` (avant lazy.nvim) :
```lua
vim.opt.runtimepath:prepend(vim.fn.expand("~/.local/share/nvim/site/"))
```

4. **Vérifier runtimepath**
```vim
:set runtimepath?
```

5. **Désactiver TreeSitter pour vimdoc (dernier recours)**
Dans `treesitter.lua` :
```lua
ignore_install = { "vimdoc" },
```

---

## Keymaps Utiles

### Ouvrir l'aide pour un terme

**Option 1 : Aide pour le mot sous le curseur**
```lua
vim.keymap.set("n", "<leader>h", function()
  vim.cmd("help " .. vim.fn.expand("<cword>"))
end, { desc = "Help for word under cursor" })
```

**Option 2 : Prompt pour écrire le terme**
```lua
vim.keymap.set("n", "<leader>h", function()
  vim.ui.input({ prompt = "Help: " }, function(term)
    if term then vim.cmd("help " .. term) end
  end)
end, { desc = "Search help" })
```

---

## Fonctions Lua Utiles

### vim.cmd() — Exécuter une commande Vim
```lua
vim.cmd("syntax enable")
vim.cmd("set number")
vim.cmd("help nvim")
```

### redir — Capturer les messages
Capturer `:mes` dans un registre `@a` :
```lua
vim.cmd("redir @a")
vim.cmd("mes")
vim.cmd("redir END")
-- Coller avec "ap
```

### put — Coller un registre dans le buffer
```lua
vim.cmd("put a")      -- Colle après la ligne courante
vim.cmd("put! a")     -- Colle avant la ligne courante
vim.cmd("0 put a")    -- Colle au début
vim.cmd("$ put a")    -- Colle à la fin
```

---

## Fenêtres Flottantes

### Fenêtre flottante avec messages
```lua
vim.keymap.set("n", "<leader>mc", function()
  -- Capturer les messages
  vim.cmd("redir @a")
  vim.cmd("mes")
  vim.cmd("redir END")
  
  -- Créer un buffer
  local buf = vim.api.nvim_create_buf(false, true)
  
  -- Mettre les messages dans le buffer
  local lines = vim.fn.split(vim.fn.getreg("a"), "\n")
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  
  -- Fenêtre flottante
  vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = 80,
    height = 20,
    row = 5,
    col = 10,
    border = "rounded",
  })
end, { desc = "Show messages in float" })
```

**Options fenêtre flottante** :
- `width`, `height` : dimensions
- `row`, `col` : position
- `border` : `"rounded"`, `"solid"`, `"shadow"`, `"double"`
- `relative` : `"editor"`, `"win"`, `"cursor"`

---

## Commandes Utiles

### TreeSitter
```vim
:TSInstall <parser>      " Installer un parser
:TSUninstall <parser>    " Désinstaller un parser
:TSUpdate                " Mettre à jour tous les parsers
:checkhealth treesitter  " Vérifier l'état de TreeSitter
```

### Help
```vim
:help <term>             " Ouvrir l'aide pour un terme
```

### Messages
```vim
:mes                     " Afficher tous les messages
:messages                " Alias pour :mes
```

---

## Configuration Recommandée

### Dans `options.lua`
```lua
-- Activer la coloration syntaxique
vim.cmd("syntax enable")

-- Ajouter runtimepath si nécessaire
vim.opt.runtimepath:prepend(vim.fn.expand("~/.local/share/nvim/site/"))
```

### Dans `treesitter.lua`
```lua
require("nvim-treesitter.configs").setup({
  ensure_installed = { "lua", "vim", "vimdoc", "javascript", "typescript", "vue" },
  auto_install = true,
  ignore_install = {},  -- Laisser vide normalement
  -- ...
})
```

---

## Notes

- `vim.opt` = options Neovim (mode Lua)
- `vim.cmd()` = exécuter une commande Vim
- `vim.fn` = fonctions Vim
- `vim.api.nvim_*` = API Neovim native (plus bas niveau)
- `runtimepath` = liste des dossiers où chercher les fichiers (plugins, syntax, etc.)
