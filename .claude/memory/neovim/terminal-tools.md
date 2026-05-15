---
name: terminal-tools
description: Terminal management (toggleterm), marks management, and utilities
metadata:
  type: reference
---

# Terminal & Tools

## Toggleterm.nvim

Gère les terminaux intégrés à Neovim avec toggle facile.

### Configuration

```lua
-- Dans tools.lua
require("toggleterm").setup({
  direction = "tab",        -- Ouvrir dans un onglet
  size = 30,                -- 30 lignes de hauteur
  open_mapping = "<leader>to"
})
```

### Keymaps

| Touche | Action | Context |
|---|---|---|
| `<leader>to` | Basculer terminal | Normal/Insert |
| `<leader>too` | Ouvrir avec count | Normal |
| `<Esc>` ou `<C-\><C-n>` | Quitter mode terminal | Terminal |

### Directions disponibles

| Direction | Comportement |
|---|---|
| `tab` | Nouvel onglet (défaut) |
| `horizontal` | Hsplit en bas |
| `vertical` | Vsplit à droite |
| `float` | Fenêtre flottante |

### Workflow

```vim
" Ouvrir terminal
<leader>to

" Dans le terminal : taper des commandes
npm start
git status

" Quitter le terminal (rester dans le buffer)
<Esc>

" Basculer off/on
<leader>to
```

### Shells supportés

- **bash** (défaut sur WSL)
- **zsh**
- **PowerShell** (Windows host)
- **cmd.exe** (Windows)

**Auto-détection** : toggleterm utilise le shell système.

---

## Marks.nvim

Gère les marques Vim avec UI et navigation améliorées.

### Keymaps

| Touche | Action |
|---|---|
| `<leader>md` | Supprimer marque sur la ligne courante |
| `<leader>mD` | Supprimer toutes les marques du buffer |
| `<leader>mn` | Aller à la marque suivante |
| `<leader>mp` | Aller à la marque précédente |
| `m<char>` | Créer marque (Vim natif) |
| `'<char>` | Aller à marque (Vim natif) |
| `` `<char>`` | Aller à marque exacte (Vim natif) |

### Utilisation

```vim
" Créer une marque nommée 'a'
ma

" Placer plusieurs marques
mb
mc

" Naviguer entre marques
<leader>mn  " Marque suivante
<leader>mp  " Marque précédente

" Supprimer
<leader>md  " Supprimer marque courante
```

### Marques auto-générant des lettres

Si `bookmarks = true`, marks.nvim crée automatiquement des marques avec `ma`, `mb`, etc.

### Marques Vim natives

| Marque | Signification |
|---|---|
| `a-z` | Marques locales au buffer |
| `A-Z` | Marques globales (entre buffers) |
| `` ` `` | Dernière position |
| `"` | Dernière édition |
| `.` | Dernière modification |
| `^` | Dernier insert |
| `<>` | Début/fin de sélection visuelle |

---

## Intégration

### Toggleterm + Marks

Combinez pour naviguer rapidement entre buffers et terminal :

```vim
" Code dans le buffer
" Mettre une marque 'a'
ma

" Ouvrir terminal
<leader>to

" Faire quelque chose
npm test

" Revenir à la marque
'a

" Revenir au terminal
<leader>to
```

---

## Configuration WSL-spécifique

### Shell dans WSL

```lua
-- Dans tools.lua (toggleterm setup)
if vim.fn.has("wsl") == 1 then
  vim.g.toggleterm_terminal_mapping = "<leader>to"
  -- Utiliser bash par défaut
  vim.opt.shell = "bash"
end
```

### Exécution de commandes Windows depuis le terminal WSL

```bash
# Dans un terminal toggleterm WSL
powershell.exe -Command "Get-ChildItem"
cmd.exe /c "dir"
```

---

## Notes

- **Toggleterm** persiste le contenu du terminal entre basculements
- **Marks** sont sauvegardés par buffer (oubliés après fermeture)
- Les deux plugins ne nécessitent **aucune configuration complexe** pour fonctionner
