---
name: wsl-tips
description: WSL 2 specific configuration, Windows interop, and performance tips
metadata:
  type: reference
---

# WSL Tips & Tricks

## 🪟 Windows Interop

| Cas d'usage | Commande |
|---|---|
| Vérifier WSL version | `wsl --version` |
| Lister distributions | `wsl --list --verbose` |
| Ouvrir dossier dans Explorer | `explorer.exe .` ou `start .` |
| Exécuter commande Windows | `cmd.exe /c "commande"` |
| Ouvrir URL dans navigateur Windows | `start https://example.com` |
| Accéder filesystem Windows | `/mnt/c/Users/username/...` |

## 🔧 Conversion de chemins

```bash
# Linux → Windows path
win_path=$(wslpath -w ~/myfile)
# /home/user/myfile → C:\Users\amett\AppData\Local\Packages\...\LocalState\home\user\myfile

# Windows → Linux path
linux_path=$(wslpath "C:\Users\amett\Downloads")
# C:\Users\amett\Downloads → /mnt/c/Users/amett/Downloads

# Utiliser wslpath -a pour chemins UNC
wslpath -a "\\\\server\\share"
```

## 🚀 Performance

### .wslconfig (Windows host)

```ini
[wsl2]
memory=8GB
processors=4
swap=4GB
localhostForwarding=true
```

### wsl.conf (Linux distro, ~/.../etc/wsl.conf)

```ini
[boot]
systemd=true

[interop]
enabled=true
appendWindowsPath=true

[user]
default=amett

[network]
hostname=wsl-host
generateHosts=true
```

## 🎯 Alias et helpers

```bash
# Ouvrir dans Explorer depuis WSL
alias explore='explorer.exe'

# Alias pour chemins Windows
alias downloads='cd /mnt/c/Users/amett/Downloads'

# Copy to Windows clipboard
alias to-win='clip.exe'  # pipe output: echo "text" | to-win

# Paste from Windows clipboard
clip-from() {
  powershell.exe -Command "Get-Clipboard"
}

# Git sur Windows avec WSL
# Ajouter dans ~/.ssh/config:
# Host github.com
#   HostName github.com
#   User git
#   IdentityFile ~/.ssh/id_ed25519
```

## 🌐 Network & X11

### Port Forwarding

```bash
# Exposer port WSL vers Windows host
# Dans PowerShell (admin):
netsh interface portproxy add v4tov4 listenport=3000 listenaddress=0.0.0.0 connectport=3000 connectaddress=WSL_IP

# Trouver WSL IP
ip addr show eth0 | grep "inet "
```

### X11 Display (X11 Server sur Windows)

```bash
# Installer X server sur Windows (VcXsrv, XMing)
# Dans WSL:
export DISPLAY=$(cat /etc/resolv.conf | grep nameserver | awk '{print $2}'):0
export LIBGL_ALWAYS_INDIRECT=1

# Vérifier
echo $DISPLAY
xhost +  # Autoriser localhost
```

## 📁 File Sync & Symlinks

- **Éviter** : Stocker projets dans `/mnt/c/...` (lent)
- **Préférer** : Utiliser `~/` (ext4 natif, rapide)
- **Symlinks** : Créer depuis WSL (Windows ne comprend pas les symlinks POSIX)

```bash
# Symlink vers dossier Windows (si besoin)
ln -s /mnt/c/Users/amett/Projects ~/win-projects

# Ou utiliser junction points Windows
mklink /D ~/win-projects "C:\Users\amett\Projects"
```

## ✅ Troubleshooting

| Problème | Solution |
|---|---|
| WSL très lent | Vérifier `.wslconfig`, ne pas stocker dans `/mnt/c` |
| Pas de réseau | `wsl --shutdown`, puis relancer |
| Systemd ne démarre pas | Vérifier `wsl.conf` [boot] systemd=true |
| SSH n'a pas de permissions | `chmod 700 ~/.ssh && chmod 600 ~/.ssh/*` |
