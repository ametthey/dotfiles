# CLAUDE.md — Configuration Neovim (Lua / lazy.nvim)

## Architecture

Configuration entièrement en **Lua**, organisée autour de **lazy.nvim** comme gestionnaire de plugins.

### Ordre de chargement (`init.lua`)
1. `vim.g.mapleader = ","` — défini en premier, avant tout plugin
2. `lua/config/options.lua` — options globales Neovim
3. `lua/config/keymaps.lua` — mappings clavier globaux
4. `lua/config/autocmds.lua` — autocommandes
5. `lua/config/lazy.lua` — bootstrap et chargement de lazy.nvim → `require("lazy").setup("plugins")`

### Plugins (`lua/plugins/`)

Chaque fichier retourne une table lazy.nvim :

| Fichier | Contenu |
|---|---|
| `lsp.lua` | Mason, mason-lspconfig, nvim-lspconfig, lazydev.nvim |
| `cmp.lua` | nvim-cmp, LuaSnip, friendly-snippets, sources cmp |
| `nav.lua` | oil.nvim, fzf + fzf.vim |
| `editor.lua` | vim-surround, tcomment_vim, doorboy.vim, taboo.vim, vim-multiple-cursors |
| `ui.lua` | nvim-solarized-lua, vim-airline + themes, indentLine, nvim-web-devicons |
| `tools.lua` | toggleterm.nvim |
| `treesitter.lua` | nvim-treesitter |

---

## Gestion des plugins (lazy.nvim)

- **Ouvrir lazy UI** : `:Lazy`
- **Sync (install + update + clean)** : `:Lazy sync` ou `<leader>pi`
- **Clean (supprimer non listés)** : `:Lazy clean` ou `<leader>pu`
- **Lockfile** : `lazy-lock.json` (versions figées)

Pour ajouter un plugin : créer ou modifier un fichier dans `lua/plugins/` et retourner la spec lazy.nvim. Relancer `:Lazy sync`.

---

## LSP (`lua/plugins/lsp.lua`)

### Serveurs installés via Mason
| Serveur | Langages |
|---|---|
| `vtsls` | TypeScript, JavaScript, Vue (via `@vue/typescript-plugin`) |
| `vue_ls` | Vue 3 |
| `lua_ls` | Lua |
| `tailwindcss` | CSS, HTML, Vue, JSX |

### Particularité Vue / vtsls
`vtsls` est configuré avec le plugin TypeScript de Vue (`@vue/typescript-plugin`) pointant vers le package installé par Mason :
```
$MASON/packages/vue-language-server/node_modules/@vue/language-server
```
Les deux serveurs `vue_ls` et `vtsls` tournent simultanément sur les fichiers `.vue`.

### Activation
```lua
vim.lsp.enable({ "vue_ls", "vtsls", "lua_ls", "tailwindcss" })
```
`lazydev.nvim` fournit l'autocomplétion LSP pour l'édition de cette config Lua.

---

## Autocomplétion (`lua/plugins/cmp.lua`)

- **Moteur** : nvim-cmp
- **Snippets** : LuaSnip + friendly-snippets (chargement VSCode lazy)
- **Sources** (ordre de priorité) : `nvim_lsp` → `luasnip` → `buffer` → `path`

### Mappings cmp
| Touche | Action |
|---|---|
| `<C-Space>` | Déclencher la complétion |
| `<CR>` | Confirmer la sélection |
| `<C-e>` | Annuler / fermer |
| `<C-n>` / `<C-p>` | Item suivant / précédent |
| `<Tab>` | Étendre ou sauter dans le snippet |

---

## Options (`lua/config/options.lua`)

| Option | Valeur |
|---|---|
| Numéros de ligne | activés (`number = true`) |
| Numéros relatifs | désactivés |
| Curseur ligne | activé (`cursorline`) |
| Indentation | 2 espaces, `expandtab`, `smartindent` |
| Clipboard | `unnamedplus` (partagé système) |
| Couleurs | `termguicolors = true`, `background = "dark"` |
| Backup | désactivé |
| Encodage | utf-8 |
| Whitespace | supprimé à la sauvegarde (`vim-better-whitespace`) |

---

## Mappings clavier (`lua/config/keymaps.lua`)

**Leader** : `,`

### Mode insertion
| Touche | Action |
|---|---|
| `jj` | Quitter le mode insertion (`<Esc>`) |
| `<leader>b` | Insérer `console.log("");` |
| `<leader>mount` | Insérer `onMounted(() => {})` |
| `<leader>c` | Insérer `class=""` |

### Navigation fenêtres
| Touche | Action |
|---|---|
| `<leader>wl/wr/wb/wt` | Déplacer focus fenêtre (gauche/droite/bas/haut) |
| `<leader>wtr/wtl/wtb/wtt` | Déplacer la fenêtre elle-même |
| `<leader>wf` | Élargir fenêtre de 40 cols |
| `<leader>w>` / `<leader>w<` | Redimensionner ±10 cols |

### Recherche
| Touche | Action |
|---|---|
| `<leader>ha` | Activer la surbrillance de recherche |
| `<leader>hn` | Désactiver la surbrillance |

### Terminal
| Touche | Action |
|---|---|
| `<leader>tv` | Terminal en vsplit |
| `<leader>tt` | Terminal dans un nouvel onglet |
| `<leader>to` | ToggleTerm (flottant) |
| `<Esc>` (mode terminal) | Retour mode normal |

### FZF / Recherche fichiers
| Touche | Action |
|---|---|
| `<leader>f` | `:GFiles` (fichiers git) |
| `<leader>ff` | `:Files` (tous fichiers) |
| `<leader>fb` | `:Buffers` |
| `<leader>fa` | `:Ag` (silver searcher) |
| `<leader>fr` | `:Rg` (ripgrep) |

### Oil (explorateur)
| Touche | Action |
|---|---|
| `-` | Ouvrir Oil dans le répertoire courant |
| `<leader>pp` | Ouvrir `~/.config/nvim` dans Oil |
| `s` (dans Oil) | Ouvrir en vsplit |

### Formatage texte
| Touche | Action |
|---|---|
| `<leader>lp` | Exploser un tableau `[a, b]` sur plusieurs lignes |
| `<leader>lm` | Mettre chaque élément séparé par `,` sur une nouvelle ligne |
| `<leader>lg` | Remplacer `"` → `'` dans tout le fichier |
| `<leader>lf` | Remplacer `'` → `"` dans tout le fichier |
| `<leader>lj` | Remplacer `"` → `'` sur la ligne courante |
| `<leader>lk` | Remplacer `'` → `"` sur la ligne courante |

### Configs (ouverture rapide)
| Touche | Fichier ouvert |
|---|---|
| `<leader>lv` | `~/.config/nvim/init.lua` |
| `<leader>ll` | `~/.config/nvim/lua/plugins/lsp.lua` |
| `<leader>lf` | `~/.config/nvim/lua/config/options.lua` |
| `<leader>lb` | `~/bash_custom/.bash_aliases` |
| `<leader>lw` | `/mnt/c/Users/amett/.wezterm.lua` |

### Divers
| Touche | Action |
|---|---|
| `ZZ` | `:q` |
| `<leader>s` | Recharger le fichier Lua courant (`:luafile %`) |
| `<leader>y` | Copier dans le presse-papier système |
| `<leader>e` | Ouvrir le diagnostic LSP flottant |
| `<leader>bo` | Fermer tous les buffers sauf l'actif |
| `<leader>pi` | `:Lazy sync` |
| `<leader>pu` | `:Lazy clean` |

---

## Autocommandes (`lua/config/autocmds.lua`)

- Surbrillance des **espaces en fin de ligne** en rouge foncé (`TrailingWhitespace`) via `matchadd` à chaque `BufWinEnter`

---

## UI

- **Colorscheme** : `solarized-flat` (`nvim-solarized-lua`, italiques activées)
- **Statusline** : `vim-airline` thème solarized, powerline fonts, tabline activée avec affichage des buffers
- **Indentation** : `indentLine` avec caractères `|`, `¦`, `┆`, `┊`
- **Icônes** : `nvim-web-devicons` (requis par oil.nvim)

---

## TreeSitter

Parsers installés automatiquement : `lua`, `vim`, `vimdoc`, `javascript`, `typescript`, `vue`.  
`auto_install = true` — les parsers manquants sont installés à l'ouverture du fichier.  
Highlight et indentation activés.

---

## Conventions

- Indentation : **2 espaces**, pas de tabs
- Encodage : **utf-8**
- Les espaces en fin de ligne sont **supprimés automatiquement** à la sauvegarde
- Clipboard partagé avec le système (`unnamedplus`)
- Fond : **dark** (solarized)
- Le fichier `lazy-lock.json` **doit être commité** pour reproduire l'environnement

## Notes de migration

L'ancienne config utilisait VimScript (`init.vim`) avec vim-plug. Elle a été entièrement réécrite en Lua avec lazy.nvim. Le fichier `autoload/__plug.vim` est un vestige de l'ancienne config et n'est plus utilisé.
