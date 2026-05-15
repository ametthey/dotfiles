---
name: ssh-essentials
description: SSH configuration, key management, and common patterns
metadata:
  type: reference
---

# SSH Essentials

## 🔑 Key Management

| Tâche | Commande |
|---|---|
| Générer clé SSH | `ssh-keygen -t ed25519 -C "email@example.com"` |
| Lister clés chargées | `ssh-add -l` |
| Ajouter clé à l'agent | `ssh-add ~/.ssh/id_ed25519` |
| Supprimer une clé de l'agent | `ssh-add -d ~/.ssh/id_ed25519` |
| Afficher fingerprint | `ssh-keygen -l -f ~/.ssh/id_ed25519.pub` |

## 📋 Config SSH (~/.ssh/config)

```
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/github_ed25519
  AddKeysToAgent yes
  
Host *.example.com
  User amett
  Port 2222
  IdentityFile ~/.ssh/id_ed25519
  StrictHostKeyChecking accept-new
```

## 🔌 Connexions courantes

| Cas d'usage | Commande |
|---|---|
| Connexion simple | `ssh user@host` |
| Port custom | `ssh -p 2222 user@host` |
| Clé spécifique | `ssh -i ~/.ssh/custom_key user@host` |
| Verbose (debug) | `ssh -vvv user@host` |
| Tunnel local (port forward) | `ssh -L 8080:localhost:3000 user@host` |
| Tunnel reverse | `ssh -R 3000:localhost:8080 user@host` |
| SOCKS proxy | `ssh -D 1080 user@host` |
| Sans authentification TTY | `ssh -T user@host` |

## 🛡️ Bonnes pratiques

- **Permissions strictes** : `chmod 700 ~/.ssh && chmod 600 ~/.ssh/*`
- **Agent SSH** : Lancer `eval $(ssh-agent -s)` pour persister dans le shell
- **Timeouts** : Ajouter `ServerAliveInterval 60` dans `~/.ssh/config` pour éviter déconnexions
- **Clés séparées** : Une clé par service (GitHub, serveurs, etc.)
- **Passphrases** : Toujours protéger les clés privées avec une passphrase
