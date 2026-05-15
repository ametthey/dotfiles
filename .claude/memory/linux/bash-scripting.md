---
name: bash-scripting
description: Bash scripting fundamentals, functions, patterns, and best practices
metadata:
  type: reference
---

# Bash Scripting

## 📝 Shebang et bonnes pratiques

```bash
#!/bin/bash
set -euo pipefail  # Exit on error, undefined vars, pipe fails
IFS=$'\n\t'        # Safe IFS
```

## 🔢 Variables et Expansion

| Pattern | Signification |
|---|---|
| `${var}` | Variable simple |
| `${var:-default}` | Défaut si vide/indéfini |
| `${var:=default}` | Assigner défaut si vide |
| `${var:?error}` | Erreur si vide |
| `${var%pattern}` | Supprimer suffixe |
| `${var#pattern}` | Supprimer préfixe |
| `${var/old/new}` | Remplacer (première) |
| `${var//old/new}` | Remplacer (tous) |
| `${#var}` | Longueur |
| `${!var}` | Indirection (expansions) |

## 🎯 Fonctions utiles

```bash
# Fonction simple
function my_func() {
  local var="$1"  # Variable locale
  echo "Paramètre: $var"
}

# Vérifier si fichier existe
if [[ -f "$file" ]]; then
  echo "Fichier existe"
fi

# Boucle sur lignes d'un fichier
while IFS= read -r line; do
  echo "$line"
done < "$file"

# Array iteration
for item in "${array[@]}"; do
  echo "$item"
done

# Trap for cleanup
trap 'rm -f "$tmpfile"' EXIT
```

## 🔍 Tests et Conditionnels

| Test | Signification |
|---|---|
| `[[ -f $file ]]` | Fichier existe |
| `[[ -d $dir ]]` | Dossier existe |
| `[[ -z $var ]]` | String vide |
| `[[ -n $var ]]` | String non-vide |
| `[[ $a == $b ]]` | Égalité string |
| `[[ $a -eq $b ]]` | Égalité numérique |
| `[[ $a -lt $b ]]` | Inférieur à |
| `[[ -x $file ]]` | Fichier exécutable |

## 📤 I/O et Pipes

```bash
# Redirection
command > file       # Stdout → fichier
command 2> file      # Stderr → fichier
command &> file      # Tout → fichier
command 2>&1         # Stderr → Stdout

# Pipe
command1 | command2  # Stdout de cmd1 → Stdin de cmd2

# Here-document
cat << EOF
Multi-line text
EOF

# Process substitution
diff <(cmd1) <(cmd2)
```

## ⚙️ Patterns courants

```bash
# Logging avec timestamp
log() { echo "[$(date +'%Y-%m-%d %H:%M:%S')] $*"; }

# Exécuter et capturer output
output=$(command)

# Itérer sur args
for arg in "$@"; do
  echo "$arg"
done

# Vérifier paramètre
if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <argument>"
  exit 1
fi

# Confirmation interactive
read -p "Continuer ? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  echo "OK"
fi
```
