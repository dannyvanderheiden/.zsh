# Fuzzy search, e.g. through the history with Ctrl+R
if (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi
