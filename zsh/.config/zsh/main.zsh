#!/usr/bin/env zsh

# INFO: Pre load hook
source "$DINNO_ZSH_DIR/pre_load.zsh"

# INFO: Load plugins
if ! source "$DINNO_ZSH_DIR/plugins.zsh"; then
  autoload -Uz compinit
  compinit -i
fi

# INFO: Post load hook
sourcefiles "$DINNO_ZSH_DIR/post_load.zsh"
