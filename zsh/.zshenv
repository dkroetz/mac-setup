# Machine-local overrides & secrets (loaded for all zsh invocations)
[[ -f "$HOME/.zshenv.local" ]] && source "$HOME/.zshenv.local"

# Unversioned Homebrew python/pip fallback (kept at end of PATH so .venv/pdm/mise always win)
typeset -U path
path=(
  $path
  /opt/homebrew/opt/python/libexec/bin(N-/)
)
