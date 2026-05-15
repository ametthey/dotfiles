---
name: lsp-completion
description: LSP servers, Mason, vtsls Vue config, and autocompletion setup
metadata:
  type: reference
---

# LSP & Completion

## Mason (`lua/plugins/lsp.lua`)

### Serveurs LSP Installés

| Serveur | Langages | Package |
|---|---|---|
| **vtsls** | TypeScript, JavaScript, Vue (via `@vue/typescript-plugin`) | language-servers/typescript-language-server |
| **vue_ls** | Vue 3 | vue-language-server |
| **lua_ls** | Lua (config Neovim) | lua-language-server |
| **tailwindcss** | CSS, HTML, Vue, JSX, JavaScript, TypeScript | tailwindcss-language-server |
| **cssls** | CSS, SCSS, Less | vscode-langservers-extracted |

### Installation & Gestion

```bash
# Ouvrir Mason UI
:Mason

# Installer un serveur
:MasonInstall lua_ls vtsls vue_ls tailwindcss cssls

# Syncer avec lazy.nvim
:Lazy sync
```

**Verrouillage** : Versions figées dans `lazy-lock.json` et `mason-lock.json` pour reproductibilité.

---

## Vue TypeScript avec vtsls

### Configuration spéciale

`vtsls` est configuré avec le plugin TypeScript de Vue pour supporter correctement `.vue` files :

```lua
-- Dans lsp.lua
{
  "yioneko/vtsls",
  ft = { "typescript", "javascript", "vue" },
  config = function()
    require("lspconfig").vtsls.setup({
      settings = {
        typescript = {
          plugins = {
            {
              name = "@vue/typescript-plugin",
              location = vim.fn.stdpath("data") .. 
                "/mason/packages/vue-language-server/node_modules/@vue/language-server",
              languages = { "vue" }
            }
          }
        }
      }
    })
  end
}
```

### Activation

- **vtsls** + **vue_ls** tournent simultanément sur `.vue`
- Auto-complétion hybride (Types TS + Templates Vue)

```lua
vim.lsp.enable({ "vtsls", "vue_ls", "lua_ls", "tailwindcss", "cssls" })
```

---

## Autocompletion (`lua/plugins/cmp.lua`)

### Architecture

- **Moteur** : `nvim-cmp` (completion engine)
- **Snippets** : `LuaSnip` (runtime) + `friendly-snippets` (VSCode format library)
- **Sources** (ordre de priorité) :
  1. `nvim_lsp` — Completions LSP
  2. `luasnip` — Snippet expansions
  3. `buffer` — Mots du buffer courant
  4. `path` — Chemins fichiers

### Keymaps cmp

| Touche | Action |
|---|---|
| `<C-Space>` | Déclencher menu complétions |
| `<CR>` | Confirmer sélection / étendre snippet |
| `<C-e>` | Annuler / fermer menu |
| `<C-n>` | Item suivant |
| `<C-p>` | Item précédent |
| `<C-f>` | Aller au paramètre suivant du snippet |
| `<C-b>` | Aller au paramètre précédent du snippet |
| `<Tab>` | Étendre ou sauter (configurable) |

### Snippets

`friendly-snippets` fournit des templates VSCode pour :
- JavaScript/TypeScript (React, Vue)
- HTML, CSS
- Lua
- Bash, etc.

**Auto-expansion** : Les snippets s'étendent si le curseur précède une ligne vide.

---

## lazydev.nvim

Fournit **autocomplétion Lua natives** pour cette configuration Neovim :

```lua
{
  "folke/lazydev.nvim",
  ft = "lua",
  opts = {
    library = { "lazy.nvim" }
  }
}
```

Cela active l'autocomplétion pour :
- `vim.api.*` API de Neovim
- `vim.fn.*` fonctions Vim
- `vim.lsp.*` API LSP
- Modules lazy.nvim (`lazy.nvim`, `lazy.util`, etc.)

---

## Diagnostics LSP

### Keymaps

| Touche | Action |
|---|---|
| `<leader>e` | Afficher diagnostic LSP flottant (même ligne) |

### Affichage

- Erreurs en **red underline**
- Avertissements en **yellow underline**
- Infos en **blue underline**

### Configuration dans `lua/config/diagnostic.lua`

```lua
vim.diagnostic.config({
  virtual_text = false,  -- Ne pas afficher en virtual text
  signs = true,          -- Afficher dans gutter
  underline = true,      -- Souligner les erreurs
  float = { border = "rounded" }
})
```

---

## Notes

- **Toutes les sources cmp** supportent la fuzzy completion
- **LuaSnip** recharge automatiquement les snippets depuis `friendly-snippets` lors du chargement
- **Vue** require les deux serveurs `vtsls` + `vue_ls` pour coexistence sans conflits
