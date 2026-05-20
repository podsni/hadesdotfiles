# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  sudo
  vi-mode
  z
)

source $ZSH/oh-my-zsh.sh

# Aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias update='sudo apt update && sudo apt upgrade -y'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Vi mode
bindkey -v
export KEYTIMEOUT=1

# Git helpers
shove() {
  git add .
  git commit -m "$*"
  echo -n "Push to origin? (y/n): "
  read confirm
  if [[ "$confirm" =~ ^[Yy]$ ]]; then
    git push origin
  else
    echo "❌ Push cancelled."
  fi
}

shovenc() {
  git add .
  git commit --allow-empty-message -m ""
  echo -n "Push to origin? (y/n): "
  read confirm
  if [[ "$confirm" =~ ^[Yy]$ ]]; then
    git push origin
  else
    echo "❌ Push cancelled."
  fi
}

# fnm (Node version manager)
FNM_PATH="$HOME/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env)"
fi

# Go
if [ -d /usr/local/go/bin ]; then
  export PATH=$PATH:/usr/local/go/bin
  export GOPATH=$HOME/go
  export PATH=$PATH:$GOPATH/bin
fi

# Bun
if [ -d "$HOME/.bun" ]; then
  export BUN_INSTALL="$HOME/.bun"
  export PATH="$BUN_INSTALL/bin:$PATH"
fi

# pnpm
PNPM_HOME="$HOME/.local/share/pnpm"
if [ -d "$PNPM_HOME" ]; then
  case ":$PATH:" in
    *":$PNPM_HOME:"*) ;;
    *) export PATH="$PNPM_HOME:$PATH" ;;
  esac
fi

# Deno
[ -f "$HOME/.deno/env" ] && . "$HOME/.deno/env"

# Local bin
[ -d "$HOME/.local/bin" ] && export PATH="$HOME/.local/bin:$PATH"
[ -d "$HOME/bin" ] && export PATH="$HOME/bin:$PATH"

# Linuxbrew
[ -x /home/linuxbrew/.linuxbrew/bin/brew ] && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"

# Load local overrides (secrets, machine-specific config)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
