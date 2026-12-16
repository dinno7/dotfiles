#! /usr/bin/env bash

setopt globdots

# INFO: Load pre functions to get access to some initial functions
[ -s "$DINNO_ZSH_DIR/pre_functions.zsh" ] && source "$DINNO_ZSH_DIR/pre_functions.zsh"

# INFO: load static envs
sourcefiles "$DINNO_ZSH_DIR/envs.zsh" "$DINNO_ZSH_DIR/paths.zsh"

# INFO: Run tmux session
if [[ "$WITHOUT_TMUX" != "true" && -z "$TMUX" && -o interactive && -t 0 && -t 1 ]] && cmd_exists tmux; then
  session_name="$(capitalize_word "$DEFAULT_USER")"
  if tmux has -t "$session_name" 2>/dev/null; then
    session_name="$session_name-$(tr -dc 'A-Za-z0-9' </dev/urandom | head -c 3)"
  fi
  echo "Starting \"$session_name\" session in Tmux..."
  tmux new -A -s "$session_name"
  return 0
fi

# INFO: Load zsh-related tools
autoload -U add-zsh-hook
autoload -Uz zmv
