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
| `ui.lua` | nvim-solarized-lua, indentLine, nvim-web-devicons |
| `lualine.lua` | lualine.nvim (statusline + tabline) |
| `keyhelper.lua` | which-key.nvim (aide sur les keymaps) |
| `tools.lua` | toggleterm.nvim, marks.nvim |
| `treesitter.lua` | nvim-treesitter |
| `claude.lua` | claudecode.nvim (intégration Claude Code) |

---

## Gestion des plugins (lazy.nvim)

- **Ouvrir lazy UI** : `:Lazy`
- **Sync (install + update + clean)** : `:Lazy sync` ou `<leader>pi`
- **Clean (supprimer non listés)** : `:Lazy clean` ou `<leader>pu`
- **Lockfile** : `lazy-lock.json` (versions figées)

Pour ajouter un plugin : créer ou modifier un fichier dans `lua/plugins/` et retourner la spec lazy.nvim. Relancer `:Lazy sync`.

---

## Logging des erreurs (`lua/config/log.lua`)

Module de logging personnalisé pour la configuration Neovim. Tous les logs sont écrits dans :
```
~/.local/share/nvim/nvim_errors.log
```

### Utilisation en Lua

```lua
local log = require("config.log")

log.error("Message d'erreur")    -- Écrit [YYYY-MM-DD HH:MM:SS] ERROR: ...
log.warn("Avertissement")        -- Écrit [YYYY-MM-DD HH:MM:SS] WARN: ...
log.info("Information")          -- Écrit [YYYY-MM-DD HH:MM:SS] INFO: ...
```

Chaque appel affiche aussi une notification dans Neovim (❌ / ⚠️ / ℹ️ ) en haut à droite.

### Keymaps
| Touche | Action |
|---|---|
| `<leader>lg` | Afficher et éditer le fichier log |
| `<leader>lc` | Vider le fichier log |

### Exemple d'intégration
Dans un plugin, capturez les erreurs et loggez-les :
```lua
local log = require("config.log")

local function setup_plugin()
  local ok, err = pcall(function()
    -- code du plugin
  end)
  if not ok then
    log.error("Erreur setup plugin: " .. tostring(err))
  else
    log.info("Plugin configuré avec succès")
  end
end
```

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

## Claude Code Integration (`lua/plugins/claude.lua`)

Plugin **claudecode.nvim** pour intégration avec Claude Code via keymaps :

| Touche | Action |
|---|---|
| `<leader>ac` | Basculer Claude Code |
| `<leader>af` | Focus Claude |
| `<leader>ar` | Reprendre Claude |
| `<leader>aC` | Continuer Claude |
| `<leader>am` | Sélectionner le modèle Claude |
| `<leader>ab` | Ajouter buffer courant à Claude |
| `<leader>as` | Envoyer sélection à Claude (mode visuel) |
| `<leader>aa` | Accepter diff |
| `<leader>ad` | Refuser diff |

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
| `<leader>n` | Insérer `nnoremap <leader>` |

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
| `-` | Ouvrir Oil dans le répertoire courant (remplace le buffer) |
| `<leader>o` | Oil en vsplit à gauche du fichier actuel |
| `<leader>-` | Oil dans un nouvel onglet |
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
| `<leader>?` | Afficher l'aide des keymaps (which-key) |

### Marks (gestion des marques)
| Touche | Action |
|---|---|
| `<leader>md` | Supprimer marque sur la ligne |
| `<leader>mD` | Supprimer toutes les marques du buffer |
| `<leader>mn` | Marque suivante |
| `<leader>mp` | Marque précédente |

### Terminal
| Touche | Action |
|---|---|
| `<leader>to` | Basculer toggleterm |
| `<leader>too` | Ouvrir toggleterm (avec count) |
| `t` + `<Esc>` | Quitter le mode terminal |

---

## Which-key (`lua/plugins/keyhelper.lua`)

Plugin **which-key.nvim** pour afficher l'aide contextuelle des keymaps avec icônes :

- **Preset** : helix (design épuré)
- **Délai** : 200ms avant affichage
- **Icônes** : intégration avec `mini.icons` et `nvim-web-devicons`
- **Symboles** : breadcrumb (»), separator (➜), group (+), ellipsis (…)
- **Options** :
  - Marques et registres affichés
  - Vérification orthographe (20 suggestions)
  - Présets activés : operators, motions, text_objects, windows, nav, z, g
  - Fenêtre sans chevauchement avec border double, padding et titre centré
  - Largeur min/max : 20–60 colonnes
  - Tri : local → order → group → alphanum → mod

**Groupes de keymaps** (`lua/config/which_key_config.lua`) :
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
| `<leader>?` | Keymaps Help | 󰌒 |

**Raccourci** : `<leader>?` affiche l'aide des keymaps du buffer courant avec icônes.

---

## Autocommandes (`lua/config/autocmds.lua`)

- Surbrillance des **espaces en fin de ligne** en rouge foncé (`TrailingWhitespace`) via `matchadd` à chaque `BufWinEnter`

---

## UI

- **Colorscheme** : `solarized-flat` (`nvim-solarized-lua`, italiques activées)
- **Statusline** : `lualine.nvim` thème solarized_dark, avec mode/branch/filename/filetype/progress/location
- **Tabline** : affichage des buffers et onglets via lualine
- **Indentation** : `indentLine` avec caractères `|`, `¦`, `┆`, `┊`
- **Icônes** : `nvim-web-devicons` (requis par oil.nvim)
- **Aide keymaps** : `which-key.nvim` preset modern avec affichage sur `<leader>?`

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

## Lualine (`lua/plugins/lualine.lua`)

Plugin **lualine.nvim** remplace vim-airline pour la statusline et tabline :

- **Thème** : solarized_dark
- **Icônes** : activées (nécessite nvim-web-devicons)
- **Sections statusline** :
  - `lualine_a` : mode
  - `lualine_b` : branche git
  - `lualine_c` : nom du fichier
  - `lualine_x` : type de fichier
  - `lualine_y` : progression (%)
  - `lualine_z` : localisation (ligne:colonne)
- **Tabline** :
  - `lualine_a` : buffers
  - `lualine_z` : onglets

---

## Toggleterm (`lua/plugins/tools.lua`)

Plugin **toggleterm.nvim** pour gérer les terminaux :

- **Direction** : tab (ouvre dans un onglet)
- **Taille** : 30 lignes
- Keymaps : `<leader>to` (basculer), `<leader>too` (compté)

---

## Marks (`lua/plugins/tools.lua`)

Plugin **marks.nvim** pour gérer les marques Vim :

- `<leader>md` : supprimer marque sur la ligne
- `<leader>mD` : supprimer tous les marques du buffer
- `<leader>mn` : marque suivante
- `<leader>mp` : marque précédente

---

## Notes de migration

- L'ancienne config utilisait VimScript (`init.vim`) avec vim-plug, entièrement réécrite en Lua avec lazy.nvim
- `vim-airline` a été remplacée par `lualine.nvim` (statusline plus moderne et maintenable)
- Le fichier `autoload/__plug.vim` est un vestige de l'ancienne config et n'est plus utilisé
- **claudecode.nvim** a été ajoutée pour intégration avec Claude Code
