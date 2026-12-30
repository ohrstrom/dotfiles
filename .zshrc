
# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt APPEND_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_FIND_NO_DUPS

# Runtime
export PYRIGHT_PYTHON_GLOBAL_NODE=on

# Completion
autoload -Uz compinit
compinit

# Prompt
# PROMPT='%1~ > '
# RPROMPT=''

# Prompt
if [[ -n "$SSH_CONNECTION" ]]; then
  PROMPT='%F{cyan}%m:%1~%f > '
else
  PROMPT='%1~ > '
fi
RPROMPT=''

# Utility
alias pw='env LC_CTYPE=C LC_ALL=C tr -dc "A-Z" < /dev/urandom | head -c 24; echo'
alias reload='source ~/.zshrc'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias '~'='cd ~'
alias -- -='cd -'

# Listing
alias ll='ls -alF'
alias lt='ls -ltr'

# Git
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gco='git checkout'

# Docker
alias dps='docker ps'
alias dc='docker compose'
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcl='docker compose logs'
alias dcps='docker compose ps'
alias dcls='docker compose ls'

# Media
alias ffp='ffplay -nodisp -hide_banner -icy 1 -loglevel verbose'

# Integrations
if (( $+commands[direnv] )); then
  export DIRENV_LOG_FORMAT=""
  eval "$(direnv hook zsh)"
fi

if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi

if (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi

if (( $+commands[atuin] )); then
  eval "$(atuin init zsh --disable-ctrl-r --disable-up-arrow)"
  bindkey '^A' atuin-search
fi

# Zellij project sessions
zj() {
  zellij attach --create "${1:-${PWD:t}}"
}

# Remote Zellij sessions
zjr() {
  local session="${1:-${PWD:t}}"
  local remote_dir="${PWD#$HOME/}"

  ssh -t lbox "zsh -lc 'cd ~/${(q)remote_dir} && zellij attach --create ${(q)session} options --theme nord'"
}

# Remote Zellij sessions (attach only)
zjar() {
  local session="${1:-${PWD:t}}"
  ssh -t lbox "zsh -lc 'zellij attach ${(q)session}'"
}

# tmux-based project sessions
tj() {
  tmux new-session -A -s "${1:-${PWD:t}}" -c "$PWD"
}

# tmux-based remote project sessions
tjr() {
  local session="${1:-${PWD:t}}"
  local remote_dir="${PWD#$HOME/}"
  local cmd="cd ~/${(q)remote_dir} && tmux new-session -A -s ${(q)session}"

  ssh -t lbox "zsh -lc ${(q)cmd}"
}

# tmux-based remote sessions (attach only)
tjar() {
  local session="${1:-${PWD:t}}"
  local cmd="tmux attach-session -t ${(q)session}"

  ssh -t lbox "zsh -lc ${(q)cmd}"
}