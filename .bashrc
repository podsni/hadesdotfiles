export CLICOLOR=1
export PS1='\u@\h:\[\e[33m\]\w\[\e[0m\]\$ '
export EDITOR='vim'

. "$HOME/.local/bin/env" 2>/dev/null
[ -d "$HOME/bin" ] && export PATH="$HOME/bin:$PATH"
[ -f "$HOME/.deno/env" ] && . "$HOME/.deno/env"
