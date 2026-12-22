# Settings
##########

# Shell
export SHELL=$(which zsh)


# Options
##########

# Share history between all open sessions
setopt share_history
# Beep!
setopt beep
# Treat the #, ~ and ^ characters as part of patterns for filename generation
setopt extendedglob
# Print an error if a pattern for filename generation has no matches
setopt nomatch
# Ignore duplications in history
setopt hist_ignore_all_dups
# Don't name directories automatically
unsetopt auto_name_dirs
# Use own prompt
setopt prompt_subst

# Prompt
PROMPT='$(~/.zsh/script/prompt $?)'
RPROMPT=''

# History
HISTFILE=~/.histfile
HISTSIZE=100000
SAVEHIST=100000
# Don't write these commands to the history file
HISTORY_IGNORE='(ls|ll|la|l.|pwd|exit|clear|clr)'

ulimit -Sn 10240
