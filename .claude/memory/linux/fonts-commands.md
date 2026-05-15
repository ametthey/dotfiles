---
name: fonts-command-reference
description: Quick reference for font-related Linux commands
metadata:
  type: reference
---

# Commandes Fonts Linux

## 📋 Lister les polices

| Commande | Description | Sortie |
|---|---|---|
| `fc-list` | Liste toutes les polices du système | Format complet : chemin + famille + style |
| `fc-list : family \| sort \| uniq` | Liste noms des familles uniquement | Noms triés, sans doublons, sans chemin |
| `fc-list ~/.local/share/fonts /usr/share/fonts : family \| sort \| uniq` | Liste polices utilisateur + système | Noms uniquement |

## 🔍 Filtrer / Rechercher

| Commande | Description |
|---|---|
| `fc-list \| grep "Mono"` | Filtrer polices contenant "Mono" |
| `fc-list : family file style \| grep "DejaVu"` | Afficher chemin + style pour une famille spécifique |

## 🛠️ Gérer le cache

| Commande | Description |
|---|---|
| `fc-cache -fv ~/.local/share/fonts` | Rafraîchir le cache après ajout/suppression de polices |

## 📂 Naviguer / Ouvrir

| Commande | Description | Outil |
|---|---|---|
| `xdg-open ~/.local/share/fonts` | Ouvrir le dossier des polices dans l'explorateur | GUI |
| `nvim ~/.local/share/fonts` | Ouvrir le dossier dans Neovim | Neovim |
| `ls ~/.local/share/fonts` | Lister fichiers du répertoire | Shell |
