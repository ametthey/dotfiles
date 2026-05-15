---
name: cli-essentials
description: Essential CLI tools, pipes, and text processing patterns
metadata:
  type: reference
---

# CLI Essentials

## 🔍 find & locate

```bash
# Trouver fichiers par nom
find . -name "*.js"
find . -iname "*.JS"  # Case-insensitive

# Trouver par type
find . -type f        # Fichiers
find . -type d        # Dossiers
find . -type l        # Symlinks

# Trouver par taille
find . -size +100k    # Plus de 100KB
find . -size -1M      # Moins de 1MB

# Exécuter commande sur résultats
find . -name "*.tmp" -exec rm {} \;
find . -name "*.bak" -delete
find . -type f -exec chmod 644 {} \;

# Trouver modifié récemment
find . -mtime -7      # Modifié dans les 7 derniers jours
find . -mmin -30      # Modifié dans les 30 dernières minutes

# Regex
find . -regex ".*\.(js|ts)$"
find . -path "*/node_modules" -prune -o -name "*.js"
```

## 🔗 grep & patterns

```bash
# Recherche simple
grep "pattern" file
grep -r "pattern" .   # Récursif

# Options courantes
grep -i "pattern"     # Case-insensitive
grep -n "pattern"     # Afficher numéros de ligne
grep -c "pattern"     # Compter matches
grep -l "pattern" *   # Afficher noms de fichiers
grep -v "pattern"     # Inverser (exclure)
grep -E "regex"       # Extended regex
grep -o "pattern"     # Afficher uniquement match

# Contexte
grep -B2 "pattern"    # 2 lignes avant
grep -A3 "pattern"    # 3 lignes après
grep -C2 "pattern"    # 2 lignes avant et après

# Colorer output
grep --color=auto "pattern" file
alias grep='grep --color=auto'
```

## 🏗️ sed & awk

```bash
# sed = stream editor (remplacer, supprimer, etc.)
sed 's/old/new/' file          # Remplacer (première occurrence/ligne)
sed 's/old/new/g' file         # Global
sed 's/old/new/2' file         # 2e occurrence
sed -i 's/old/new/g' file      # In-place
sed '5d' file                  # Supprimer ligne 5
sed '/pattern/d' file          # Supprimer lignes contenant pattern
sed -n '10,20p' file           # Afficher lignes 10-20

# awk = text processing (colonnes, fields, etc.)
awk '{print $1}' file          # Afficher 1re colonne
awk -F: '{print $1}' /etc/passwd  # Délimiteur personnalisé
awk 'NR > 10 {print}' file     # Sauter 10 premières lignes
awk '$2 > 100' file            # Filtrer colonnes
awk '{sum += $1} END {print sum}' file  # Somme colonne
```

## 📊 cat, head, tail, sort

```bash
# Affichage
cat file              # Afficher
cat -n file           # Avec numéros de ligne
cat file1 file2       # Concaténer

head -20 file         # 20 premières lignes
tail -20 file         # 20 dernières lignes
tail -f file          # Suivi (comme less +F)

# Tri
sort file             # Trier alphabétique
sort -n file          # Trier numérique
sort -u file          # Unique
sort -r file          # Reverse

# Unique (après sort)
uniq file
sort file | uniq -c   # Compter occurrences
```

## 🔀 cut, tr, xargs

```bash
# cut = extraire colonnes/caractères
cut -d: -f1 /etc/passwd       # Délimiteur + champs
cut -c1-10 file               # Caractères 1-10

# tr = translate/delete
tr 'a-z' 'A-Z' < file         # Uppercase
tr -d ' ' < file              # Supprimer espaces
tr -s ' ' < file              # Squeeze (remplacer multiples par 1)

# xargs = construire arguments
find . -name "*.tmp" | xargs rm
echo "file1 file2 file3" | xargs cat

# Paralléliser
find . -name "*.log" | xargs -P4 -I {} gzip {}  # 4 processus parallèles
```

## 🔗 Pipes et redirection

```bash
# Chaîner commandes
cmd1 | cmd2 | cmd3

# Redirection
cmd > file            # Stdout → fichier (overwrite)
cmd >> file           # Stdout → fichier (append)
cmd 2> error.log      # Stderr → fichier
cmd &> all.log        # Stdout + Stderr → fichier
cmd 2>&1              # Stderr → Stdout
cmd > /dev/null 2>&1  # Supprimer tout output

# Tee (afficher + sauvegarder)
cmd | tee output.log
cmd | tee -a output.log  # Append
```

## ⚡ Alias efficaces

```bash
alias ll='ls -lh'
alias la='ls -la'
alias lt='ls -ltr'  # Tri par date modifiée

alias grep='grep --color=auto'
alias less='less -R'  # Conserver les couleurs

# Navigation
alias cd..='cd ..'
alias ...='cd ../..'

# Git-like
alias gs='git status'
alias gc='git commit'
alias gd='git diff'
```
