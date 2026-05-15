---
name: fzf-vim-functions
description: Custom fzf.vim functions in fuzzy.lua and messages popup
metadata:
  type: reference
---

## Fonctions fzf.lua dans `nvim/lua/plugins/fuzzy.lua`

### 1. `X.find_sort()` (ligne 3-18)
- Source: `id --type f --hiden --follow --exclude .git` (commande fd — cherche les fichiers)
- Options: reverse, border, height 40%, multi-select, preview avec bat, toggle preview avec ctrl-/
- **Note**: `opts` devrait s'appeler `options` pour fzf.vim (à vérifier si ça marche)

### 2. `X.delete_buffers()` (ligne 20-39)
- Récupère la liste des buffers avec `:ls`
- Multi-select (cocher avec Alt+X)
- Alt+A sélectionne tout et valide
- Supprime les buffers cochés avec `bwipeout`

**Keybinds dans delete_buffers:**
- `alt-x:toggle` — cocher/décocher un buffer
- `alt-a:select-all+accept` — sélectionner tout et partir

## Messages Popup (`nvim/lua/config/keymaps.lua`)

### Fonction `open_messages_popup()` (après ligne 41)
- Affiche l'historique des messages (`:messages`) dans une **fenêtre flottante**
- Fenêtre centrée, 100 cols de large, max 20 lignes
- Bordure `rounded`, titre ` Messages ` centré
- Fermer avec `q` ou `<Esc>`
- Keymap: `<leader>E` ou commande `:MessagesPop`

**À explorer:** L'utilisateur veut explorer les highlights (`NormalFloat`, `Normal`, etc.) pour ajuster le style de la popup — il regarde dans Neovim pour voir ce qu'il préfère.

## Tâches en attente
- Vérifier si `opts` vs `options` dans fuzzy.lua fonctionne correctement
- Attendre feedback sur le style de la popup messages (highlight groups)
