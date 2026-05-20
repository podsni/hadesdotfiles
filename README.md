# hadesDotfile

Dotfiles portable untuk setup server baru dengan satu command.

## Quick Install

```bash
git clone https://github.com/dwirx/hadesDotfile.git ~/hadesDotfile
cd ~/hadesDotfile
./install.sh
```

## Yang Terinstall

- **zsh** + Oh My Zsh (tema: robbyrussell)
- **Plugins**: zsh-autosuggestions, zsh-syntax-highlighting, sudo, vi-mode, z
- **tmux** + TPM (prefix: backtick `` ` ``)
- **vim** dengan clipboard support (OSC52 untuk SSH)

## Struktur

```
.zshrc        - Konfigurasi zsh (portable, tanpa secrets)
.bashrc       - Fallback bash config
.vimrc        - Vim config + clipboard
.tmux.conf    - Tmux config + plugins
.gitconfig    - Git identity + aliases
install.sh    - Auto-installer
```

## Config Lokal

Taruh secrets dan config spesifik mesin di `~/.zshrc.local`:

```bash
# ~/.zshrc.local (tidak di-track git)
export API_KEY="xxx"
export OLLAMA_HOST="192.168.1.100:11434"
alias kiro='kiro-cli chat --trust-all-tools'
```

## Git Aliases

| Alias | Command |
|-------|---------|
| `shove <msg>` | git add + commit + push (dengan konfirmasi) |
| `shovenc` | commit tanpa pesan + push |

## Tmux

- Prefix: `` ` `` (backtick)
- Mouse: enabled
- Mode: vi keys
- Plugins auto-install: `prefix + I` setelah pertama kali masuk tmux
