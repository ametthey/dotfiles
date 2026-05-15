---
name: treesitter-syntax
description: TreeSitter syntax highlighting, parsing, and indentation
metadata:
  type: reference
---

# TreeSitter

## Configuration (`lua/plugins/treesitter.lua`)

### Parsers Installés

| Parser | Langage | Auto-install |
|---|---|---|
| `lua` | Lua | ✅ |
| `vim` | VimScript | ✅ |
| `vimdoc` | Vim documentation | ✅ |
| `javascript` | JavaScript | ✅ |
| `typescript` | TypeScript | ✅ |
| `vue` | Vue 3 | ✅ |

**Auto-install** : Les parsers manquants sont installés automatiquement lors de l'ouverture d'un fichier.

### Installation manuelle

```vim
" Installer un parser
:TSInstall lua javascript

" Mettre à jour tous les parsers
:TSUpdate

" Afficher l'état
:TSStatus
```

---

## Features

### 1. Syntax Highlighting

TreeSitter remplace regex-based highlighting pour une **meilleure précision** :

```lua
-- Enable highlighting
require("nvim-treesitter.configs").setup({
  highlight = {
    enable = true
  }
})
```

**Avantages** :
- Contexte-aware (distingue chaînes, commentaires, code)
- Plus rapide que Vim regex
- Support des thèmes avancés (scopes semantiques)

### 2. Indentation

TreeSitter fournit l'**indentation intelligente** :

```lua
-- Enable indentation
indent = {
  enable = true
}
```

**Comportement** :
- Indentation automatique `<C-f>` respecte la structure
- Gère les cascades de parenthèses
- Support multilingue

### 3. Incremental Selection (optionnel)

```lua
-- Étendre la sélection avec TreeSitter AST
incremental_selection = {
  enable = true,
  keymaps = {
    init_selection = "<C-Space>",
    node_incremental = "<C-Space>",
    scope_incremental = "<C-s>",
    node_decremental = "<bs>"
  }
}
```

---

## Intégration avec LSP

TreeSitter et LSP travaillent ensemble :
- **TreeSitter** : Syntax highlighting + indentation
- **LSP** : Autocomplétion, diagnostics, goto definition

```lua
-- Exemple : Recherche intelligente
:TSHighlightCapturesUnderCursor  " Affiche les scopes TreeSitter sous le curseur
```

---

## Performance

TreeSitter est très performant :
- Parsing incrémental (seuls les changements sont reparsés)
- Cache des ASTs
- Prise en charge lazy-loading des parsers

### Disabler TreeSitter pour gros fichiers

```lua
-- Dans autocmds.lua (optionnel)
if vim.fn.getfsize(vim.fn.expand("%")) > 500000 then
  vim.treesitter.stop()
end
```

---

## Commandes utiles

| Commande | Action |
|---|---|
| `:InspectTree` | Afficher l'AST (Abstract Syntax Tree) |
| `:EditQuery` | Éditer les requêtes TreeSitter |
| `:TSHighlightCapturesUnderCursor` | Afficher les scopes du curseur |
| `:TSPlaygroundToggle` | Ouvrir TreeSitter playground |

---

## Notes

- **Lua** et **Vue** sont les plus critiques pour cette config
- **TypeScript** est auto-installé (dev dépendance)
- Les parsers sont en C, compilés à la première utilisation
- Aucune configuration manuelle nécessaire pour la plupart des cas d'usage
