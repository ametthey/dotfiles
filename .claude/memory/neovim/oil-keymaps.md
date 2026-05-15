---
name: oil-nvim-keymaps
description: Oil.nvim keymaps for opening files from explorer menu
metadata:
  type: reference
---

# Oil.nvim Keymaps — Ouvrir les fichiers

Quand tu es dans le menu/buffer **oil.nvim**, utilise ces keymaps pour ouvrir les fichiers :

| Touche | Action |
|---|---|
| `<CR>` (Enter) | Ouvrir le fichier dans le buffer courant |
| `<C-s>` | Ouvrir en vsplit (split vertical) |
| `<C-h>` | Ouvrir en hsplit (split horizontal) |
| `<C-t>` | Ouvrir dans un nouvel onglet |
| `<C-p>` | Prévisualiser le fichier |
| `gx` | Ouvrir avec l'application externe (PDF, image, etc.) |

Ces keymaps correspondent à `actions.select` et `actions.open_external` dans la config oil.nvim.
