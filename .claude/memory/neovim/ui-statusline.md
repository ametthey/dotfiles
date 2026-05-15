---
name: ui-statusline
description: UI plugins (solarized, lualine, which-key, indentLine, web-devicons)
metadata:
  type: reference
---

# UI & Statusline

## Solarized Dark Theme (`nvim-solarized-lua`)

Thème **solarized-flat** avec italiques activées.

### Configuration

```lua
-- Dans ui.lua
vim.cmd.colorscheme("solarized-flat")
vim.g.solarized_termtrans = 0
vim.opt.background = "dark"
```

### Couleurs principales

- **Background** : `#002b36` (dark base)
- **Texte** : `#839496` (base0)
- **Accents** : Bleu, vert, orange, rouge (solarized palette)
- **Italiques** : Activés pour commentaires et keywords

---

## Lualine.nvim (Statusline & Tabline)

Remplace `vim-airline` pour une statusline moderne et performante.

### Configuration

**Thème** : `solarized_dark`  
**Icônes** : Activées (nécessite `nvim-web-devicons`)

### Sections Statusline

```
┌─────────────────────────────────────────────────┐
│ NORMAL │ main │ init.lua  │ lua │ 42%  │ 10:5  │
└─────────────────────────────────────────────────┘
  lualine_a lualine_b lualine_c  lualine_x lualine_y lualine_z
```

| Section | Contenu | Exemple |
|---|---|---|
| `lualine_a` | Mode | `NORMAL`, `INSERT`, `VISUAL` |
| `lualine_b` | Branche git | `main`, `feature/xyz` |
| `lualine_c` | Nom du fichier | `init.lua`, `nvim-plugins.md` |
| `lualine_x` | Type de fichier | `lua`, `markdown`, `json` |
| `lualine_y` | Progression | `42%`, `100%` |
| `lualine_z` | Localisation | `10:5` (ligne:colonne) |

### Tabline

```
Buffers  │ Tabs
buf1  buf2  buf3  │ tab1  tab2
```

- **Buffers** : Liste des buffers ouverts
- **Tabs** : Onglets courants

---

## Which-key.nvim (Keymap Help)

Affiche l'aide contextuelle des keymaps avec icônes.

### Activation

| Touche | Action |
|---|---|
| `<leader>?` | Afficher l'aide des keymaps du buffer courant |

### Configuration

```lua
-- Dans keyhelper.lua
require("which-key").setup({
  preset = "helix",  -- Design épuré
  delay = 200,       -- Délai avant affichage (ms)
  icons = {
    breadcrumb = "»",
    separator = "➜",
    group = "+",
    ellipsis = "…"
  }
})
```

### Groupes de keymaps avec icônes

| Préfixe | Groupe | Icône |
|---|---|---|
| `<leader>a` | AI/Claude | 󰗎 |
| `<leader>e` | LSP/Diagnostics | 󰛨 |
| `<leader>f` | Fuzzy Find | 󰜂 |
| `<leader>l` | Lang/Formatage | 󰘠 |
| `<leader>m` | Marques | 📍 |
| `<leader>o` | Oil Explorer | 📁 |
| `<leader>p` | Plugins | 📦 |
| `<leader>r` | Rename/Refactor | 󰕘 |
| `<leader>t` | Terminal | 󰆍 |
| `<leader>w` | Windows/Splits | 󰓅 |
| `<leader>b` | Buffers | 󰕭 |
| `?` | Keymaps Help | 󰌒 |

### Preset Helix

- Symboles minimalistes
- Zones de regroupement claires
- Support des marques et registres
- Vérification orthographe (20 suggestions)
- Largeur min/max : 20–60 colonnes

---

## indentLine (Indent Visual Guides)

Affiche des lignes verticales pour montrer la hiérarchie d'indentation.

### Configuration

```lua
-- Dans ui.lua
require("ibl").setup({
  indent = {
    char = "│",
    tab_char = { "│", "¦", "┆", "┊" }  -- Caractères alternés
  }
})
```

### Caractères utilisés

| Caractère | Unicode | Nom |
|---|---|---|
| `│` | U+2502 | Box Drawings Light Vertical |
| `¦` | U+00A6 | Broken Bar |
| `┆` | U+2506 | Box Drawings Light Vertical Broken |
| `┊` | U+250A | Box Drawings Dotted Vertical |

---

## nvim-web-devicons

Icônes pour fichiers selon leur type.

### Intégration

Automatiquement intégré avec :
- **oil.nvim** : Affiche icônes dans l'explorateur
- **lualine.nvim** : Affiche icônes dans statusline
- **which-key.nvim** : Affiche icônes pour les groupes de keymaps

### Extension auto-détectées

- `.lua` → 󰢱 Lua
- `.js/.ts` → 󰌐 JavaScript/TypeScript
- `.vue` → 💚 Vue
- `.html` → 󰌐 HTML
- `.css` → 🎨 CSS
- `.md` → 📝 Markdown
- etc.

---

## Notes

- **Solarized** est optimisé pour WSL 2 + wezterm
- **Lualine** se redessine automatiquement à chaque changement
- **Which-key** affiche seulement si une clé n'est pas complète après 200ms
- **indentLine** peut être désactivée par filetype si nécessaire
