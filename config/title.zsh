case $TERM in (*xterm*|ansi)

  # Set the terminal title and tab title when switching directories
  function settab { print -Pn "\e]1;%~\a" }
  function settitle { print -Pn "\e]2;%~\a" }
  function chpwd { settab; settitle }
  settab; settitle

  # Don't show the previous command from the history for new tabs
  NEWLY_OPENED="yes"

  # Print a title literally: print -P would execute any $(...) in the command
  function raw_title { print -rn -- $'\e]'"$1;${(V)2}"$'\a' }

  # Sets the tab title to the currently running command (not process)
  preexec() {
    NEWLY_OPENED=""
    LAST_COMMAND="$1"
    raw_title 0 "★ $1"
  }

  # Sets the tab title to the result of the last run command (not process)
  # Also set the title when the last command has failed, because it's important
  precmd() {
    local success=$?
    if [[ -z $NEWLY_OPENED ]]; then
      if [[ $success != 0 ]]; then
        raw_title 0 "✘ $LAST_COMMAND"
      else
        raw_title 1 "✔ $LAST_COMMAND"
        settitle
      fi
    fi
  }
  ;;
esac
