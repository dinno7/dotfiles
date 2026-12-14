#! /usr/bin/env bash

# NOTE: Load pre
source "$DINNO_ZSH_DIR/pre_load.zsh"

# NOTE: Load zsh-related tools
autoload -U add-zsh-hook
autoload -Uz zmv

source "$DINNO_ZSH_DIR/plugins.zsh"

# NOTE: after load hook
sourcefiles "$DINNO_ZSH_DIR/after_load.zsh"
