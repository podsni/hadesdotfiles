#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

FILES=(.zshrc .bashrc .vimrc .tmux.conf .gitconfig)

info() { echo -e "\033[1;34m[INFO]\033[0m $*"; }
ok()   { echo -e "\033[1;32m[OK]\033[0m   $*"; }
warn() { echo -e "\033[1;33m[WARN]\033[0m $*"; }

# --- Symlink dotfiles ---
link_dotfiles() {
  info "Linking dotfiles..."
  mkdir -p "$BACKUP_DIR"

  for f in "${FILES[@]}"; do
    local src="$DOTFILES_DIR/$f"
    local dest="$HOME/$f"

    [ ! -f "$src" ] && continue

    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      ok "$f (already linked)"
      continue
    fi

    if [ -e "$dest" ] || [ -L "$dest" ]; then
      mv "$dest" "$BACKUP_DIR/"
      warn "$f backed up to $BACKUP_DIR/"
    fi

    ln -s "$src" "$dest"
    ok "$f -> $src"
  done
}

# --- Install dependencies ---
install_deps() {
  info "Installing dependencies..."

  # zsh
  if ! command -v zsh &>/dev/null; then
    sudo apt-get update && sudo apt-get install -y zsh
    ok "zsh installed"
  else
    ok "zsh (already installed)"
  fi

  # Oh My Zsh
  if [ ! -d "$HOME/.oh-my-zsh" ]; then
    RUNZSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    ok "oh-my-zsh installed"
  else
    ok "oh-my-zsh (already installed)"
  fi

  # zsh plugins
  local ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
  if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
  fi
  if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
  fi
  ok "zsh plugins ready"

  # tmux + tpm
  if ! command -v tmux &>/dev/null; then
    sudo apt-get install -y tmux
  fi
  if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
    git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
  fi
  ok "tmux + tpm ready"

  # vim
  if ! command -v vim &>/dev/null; then
    sudo apt-get install -y vim
  fi
  ok "vim ready"
}

# --- Set default shell ---
set_shell() {
  if [ "$SHELL" != "$(which zsh)" ]; then
    info "Changing default shell to zsh..."
    chsh -s "$(which zsh)"
    ok "Default shell set to zsh (re-login to apply)"
  else
    ok "Shell already zsh"
  fi
}

# --- Main ---
echo "╔══════════════════════════════════╗"
echo "║   hadesDotfile installer         ║"
echo "╚══════════════════════════════════╝"
echo

install_deps
link_dotfiles
set_shell

echo
info "Done! Backups in: $BACKUP_DIR"
info "Put machine-specific config in ~/.zshrc.local"
