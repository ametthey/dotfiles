---
name: navigation-exploration
description: Oil.nvim file explorer and FZF fuzzy finding
metadata:
  type: reference
---

# Navigation & File Exploration

## Oil.nvim (`lua/plugins/nav.lua`)

### Vue d'ensemble

**oil.nvim** remplace `netrw` pour un explorateur de fichiers minimaliste et performant :
- Édite les répertoires comme des buffers Vim
- Support drag-and-drop, copier/coller, renommer
- Historial de navigation
- Actions sur fichiers directement dans le buffer

### Keymaps Oil

| Touche | Action | Context |
|---|---|---|
| `-` | Ouvrir Oil (remplace le buffer courant) | Normal mode |
| `<leader>o` | Oil en vsplit à gauche | Normal mode |
| `<leader>-` | Oil dans un nouvel onglet | Normal mode |
| `<leader>pp` | Ouvrir `~/.config/nvim` dans Oil | Normal mode |
| `s` | Ouvrir fichier en vsplit | Oil mode |
| `<CR>` | Ouvrir/entrer répertoire | Oil mode |
| `W` | Ouvrir dans Windows Explorer (WSL) | Oil mode |

### Workflow

```vim
" Ouvrir Oil du répertoire du fichier courant
-

" Naviguer, créer, supprimer, renommer avec Vim motions
" Les changements s'appliquent au système de fichiers au save

:w    " Appliquer les changements
:q    " Annuler et quitter
```

---

## FZF & fzf.vim (`lua/plugins/nav.lua`)

### Commandes FZF

| Touche | Commande | Description |
|---|---|---|
| `<leader>f` | `:GFiles` | Fichiers tracés par Git |
| `<leader>ff` | `:Files` | Tous fichiers (du répertoire courant) |
| `<leader>fb` | `:Buffers` | Buffers ouverts |
| `<leader>fa` | `:Ag` | Silver Searcher (recherche contenu + nom fichier) |
| `<leader>fr` | `:Rg` | Ripgrep (plus rapide qu'Ag) |

### Navigation dans FZF

| Touche | Action |
|---|---|
| `<C-j>` / `<C-k>` | Item suivant/précédent |
| `<CR>` | Sélectionner |
| `<C-x>` | Ouvrir en split horizontal |
| `<C-v>` | Ouvrir en split vertical |
| `<C-t>` | Ouvrir dans nouvel onglet |
| `<Esc>` | Annuler |

### Configuration (`lua/plugins/nav.lua`)

```lua
-- FZF options
vim.g.fzf_action = {
  ["ctrl-t"] = "tab split",
  ["ctrl-x"] = "split",
  ["ctrl-v"] = "vsplit"
}

-- Afficher aperçu (avec bat si disponible)
vim.env.FZF_DEFAULT_OPTS = "--preview 'bat --color=always {}'"
```

### Patterns courants

```bash
# Rechercher avec ripgrep (sensible au contexte)
:Rg pattern      # Cherche "pattern" dans fichiers

# FZF avec glob patterns
:Files src/      # Limiter à un répertoire
```

---

## Recherche locale avec grep/Ag

### Integration avec FZF

- **Ag** (Silver Searcher) : recherche multi-formats, rapide
- **Rg** (Ripgrep) : plus rapide encore, respects `.gitignore`

```lua
-- Intégration personnalisée dans nav.lua
-- Affiche les résultats dans une quicklist pour manipulation
```

---

## Notes

- **Oil** excelle pour navigation de fichiers et gestion (créer, supprimer, renommer)
- **FZF** excelle pour recherche et ouverture rapide
- **Ag/Rg** excellent pour recherche de contenu dans les fichiers
- Tous trois respectent `.gitignore`
