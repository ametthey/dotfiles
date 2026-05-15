---
name: editing-plugins
description: Text editing plugins (surround, comment, doorboy, taboo, multi-cursors)
metadata:
  type: reference
---

# Editing Plugins

## vim-surround

Manipule les paires délimitantes (guillemets, parenthèses, tags HTML).

### Keymaps

| Motion | Action | Exemple |
|---|---|---|
| `cs<old><new>` | Change surrounding | `cs"'` : "hello" → 'hello' |
| `ds<char>` | Delete surrounding | `ds"` : "hello" → hello |
| `ys<motion><char>` | Add surrounding | `ysw"` : hello → "hello" |
| `S<char>` (visual) | Surround selection | Sélectionner → `S{` → {text} |

### Cas d'usage

```vim
" Changer guillemets simples en doubles
"hello" → cs"' → 'hello'

" Ajouter parenthèses autour du mot
hello → ysiw) → (hello)

" Remplacer <p> </p> par <div> </div>
<p>text</p> → cst<div> → <div>text</div>

" Supprimer les paires
(text) → ds) → text
```

---

## tcomment_vim (tcomment)

Commente/décommente lignes et blocs.

### Keymaps

| Motion | Action |
|---|---|
| `gc<motion>` | Toggle comment | `gcc` : commenter ligne courante |
| `gC<motion>` | Bloc comment | `gC` en visual : commenter bloc |

### Cas d'usage

```vim
" Commenter la ligne
gcc

" Commenter 3 lignes
3gcc

" Commenter paragraphe
gcip

" Commenter sélection
<visual-select> gc
```

### Langages supportés

- JavaScript/TypeScript : `//`
- Python : `#`
- Lua : `--`
- HTML : `<!-- -->`
- CSS : `/* */`
- etc.

---

## doorboy.vim

Auto-complète les paires délimitantes lors de la saisie.

### Comportement

| Saisie | Résultat |
|---|---|
| `{` | `{|}` (cursor au centre) |
| `[` | `[|]` |
| `(` | `(|)` |
| `"` | `"\|"` |
| `'` | `'\|'` |
| `` ` `` | `` `\|` `` |

### Navigation

- `<CR>` dans une paire : insère nouvelle ligne + indentation
- `<C-h>` : supprimer la paire
- `<C-j>` : sauter à la fermeture

---

## taboo.vim

Gestion personnalisée des onglets et noms.

### Keymaps

| Touche | Action |
|---|---|
| `<leader>tr` | Renommer onglet courant |
| `<leader>tu` | Restaurer noms d'onglet auto |

### Noms personnalisés

```vim
" Renommer onglet
:TabooRename my-project

" Restaurer
:TabooResetAll
```

---

## vim-multiple-cursors

Édition multi-curseur (style Sublime).

### Keymaps

| Touche | Action |
|---|---|
| `<C-n>` | Ajouter curseur suivant pour le mot courant |
| `<C-p>` | Curseur précédent |
| `<C-x>` | Sauter occurrence courant |
| `<Esc>` | Quitter multi-curseur |

### Workflow

```vim
" Éditer plusieurs occurrences du même mot
<C-n>   " Ajouter curseur suivant
<C-n>   " Ajouter un autre
i       " Entrer mode insertion
# type  " Éditer toutes occurrences simultanément
<Esc>   " Quitter
```

---

## Intégration

Ces plugins travaillent ensemble :
- **doorboy** insère les paires
- **surround** les manipule
- **tcomment** commente les blocs
- **multiple-cursors** édite plusieurs à la fois
- **taboo** gère les onglets
