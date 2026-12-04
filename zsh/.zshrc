# --- Environment & PATH ---
export GPG_TTY=$(tty)
export EDITOR="nvim"
export VISUAL="$EDITOR"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

typeset -U path
path=(
  "$HOME/.local/bin"
  /opt/homebrew/opt/openjdk/bin(N-/)
  /opt/homebrew/opt/postgresql@19/bin(N-/)
  $path
)

# --- History ---
HISTFILE="${HISTFILE:-$HOME/.zsh_history}"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY

# --- Completions ---
fpath=(
  /opt/homebrew/share/zsh/site-functions
  $fpath
)
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list \
  'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' \
  'r:|[._-]=* r:|=*' \
  'l:|=* r:|=*'
zstyle ':completion:*' list-colors ''

# --- Aliases & Helpers ---
ls() {
  if [[ -t 1 ]]; then
    command ls --color=auto -F "$@"
  else
    command ls --color=auto "$@"
  fi
}

alias ll='ls -lh'
alias la='ls -lAh'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias grep='grep --color=auto'
alias diff='diff --color=auto'
alias vim='nvim'
alias lg='lazygit'
alias oc='opencode'
alias clip='pbcopy'
alias keeper='PYTHONWARNINGS="ignore::FutureWarning:keepercommander.utils" keeper'

# --- Tools ---
(( $+commands[mise] ))   && eval "$(mise activate zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
(( $+commands[fzf] ))    && eval "$(fzf --zsh)"

# Prompt
(( $+commands[starship] )) && eval "$(starship init zsh)"

# --- Plugins (syntax highlighting must be last) ---
[[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] \
  && source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

[[ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] \
  && source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
