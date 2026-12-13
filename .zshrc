
# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt APPEND_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_FIND_NO_DUPS

# Completion
autoload -Uz compinit
compinit

# Prompt
PROMPT='%1~ > '
RPROMPT=''

# Aliases
alias ..='cd ..'
alias ...='cd ../..'
alias ll='ls -alF'
alias lt='ls -ltr'
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gco='git checkout'
alias dc='docker compose'
alias reload='exec zsh -l'

# Integrations
if (( $+commands[direnv] )); then
  eval "$(direnv hook zsh)"
fi

if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi

if (( $+commands[atuin] )); then
  eval "$(atuin init zsh --disable-ctrl-r --disable-up-arrow)"
  bindkey '^A' atuin-search
fi
