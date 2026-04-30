# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Architecture

Cette configuration Neovim est organisée en VimScript avec quelques fragments Lua intégrés. Elle utilise **vim-plug** comme gestionnaire de plugins.

Structure de chargement (ordre dans `init.vim`) :
1. `vim-plug/plugins.vim` — déclaration de tous les plugins
2. `general/settings.vim` — options globales Neovim
3. `general/keymappings.vim` — mappings clavier globaux
4. `conf-plug/*.vim` — configuration individuelle de chaque plugin

Le répertoire `lua/tatal/` est un module Lua chargeable via `require("tatal")`, actuellement non utilisé en production.

## Gestion des plugins

- **Gestionnaire** : vim-plug (`autoload/plug.vim`)
- **Installer les plugins** : `:PlugInstall` ou `<leader>pi`
- **Supprimer les plugins non listés** : `:PlugClean` ou `<leader>pu`

Pour ajouter un plugin : l'ajouter dans `vim-plug/plugins.vim` entre `call plug#begin()` et `call plug#end()`, puis lancer `:PlugInstall`.

Pour configurer un plugin : créer un fichier `conf-plug/<nom>.vim` et l'ajouter via `source` dans `init.vim`.

## Plugins actifs

| Plugin | Rôle |
|---|---|
| `oil.nvim` | Explorateur de fichiers (`-` ou `<leader>pp`) |
| `fzf` / `fzf.vim` | Recherche floue (`<leader>f`, `<leader>fa`, `<leader>fr`) |
| `vim-airline` | Barre de statut, thème solarized |
| `vim-surround` | Manipulation des délimiteurs |
| `tcomment_vim` | Commentaires |
| `emmet-vim` | Expansion HTML/CSS (activé sur `html`, `css`) |
| `indentLine` | Visualisation de l'indentation |
| `vim-multiple-cursors` | Curseurs multiples |
| `taboo.vim` | Renommage des onglets |
| `doorboy.vim` | Fermeture automatique des délimiteurs |
| `vim-solarized` | Thème de couleur |

## Mappings clés

- **Leader** : `,`
- `jj` — sortir du mode insertion
- `-` — ouvrir Oil (explorateur)
- `<leader>f` — FZF fichiers, `<leader>fa` — Ag, `<leader>fr` — Rg
- `<leader>wl/wr/wb/wt` — navigation entre fenêtres
- `<leader>tv` — ouvrir un terminal en vsplit
- `<leader>lv` — ouvrir `init.vim` dans un nouvel onglet
- `<leader>lf` — ouvrir `general/settings.vim`

## Conventions

- Indentation : 2 espaces (pas de tabs)
- Les espaces en fin de ligne sont supprimés automatiquement à la sauvegarde
- `init.vim` se recharge automatiquement à chaque sauvegarde
- Colorscheme : solarized (fond dark)
- Clipboard partagé avec le système (`unnamedplus`)

## Fichiers supprimés / en cours de migration

Les fichiers `conf-plug/cocnvim.vim` et `conf-plug/volar.vim` ont été supprimés (visibles dans `git status`). Si CoC ou Volar doit être réactivé, recréer ces fichiers et les ajouter dans `init.vim`.
