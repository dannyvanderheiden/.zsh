# Fuzzy search, e.g. through the history with Ctrl+R
if (( $+commands[fzf] )) && [[ -t 0 ]]; then
  source <(fzf --zsh)
fi
