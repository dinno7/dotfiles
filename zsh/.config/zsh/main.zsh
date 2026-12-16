#! /usr/bin/env bash

# INFO: Pre load hook
source "$DINNO_ZSH_DIR/pre_load.zsh"

# INFO: Load plugins
source "$DINNO_ZSH_DIR/plugins.zsh"

# INFO: Post load hook
sourcefiles "$DINNO_ZSH_DIR/post_load.zsh"
