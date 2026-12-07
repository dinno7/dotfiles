#! /usr/bin/env bash

# NOTE: Load pre
source "$DINNO_ZSH_DIR/pre_load.zsh"

# NOTE: Plugins
plugins=(
  # NOTE: Global
  urltools
  copyfile
  copypath
  # NOTE: External
  fzf-tab
  zsh-vi-mode
  zsh-you-should-use
  zsh-autosuggestions
  fast-syntax-highlighting
  # NOTE: languages & tools
  git
  npm
  rust
  golang
  docker
  docker-compose
)

# NOTE: Plugin settings
# NOTE: Make ssh-agent lazy load
zstyle :omz:plugins:ssh-agent lazy yes
zstyle :omz:plugins:ssh-agent quiet yes

# NOTE: Load zsh-related tools
autoload -U add-zsh-hook
autoload -Uz zmv

# NOTE: Additional keybinding
bindkey '\ee' edit-command-line # Press Alt+e to edit cmd in editor
bindkey '\eq' push-line-or-edit # Press Alt+q to stash current cmd

# NOTE: Setup oh my zsh
sourcefiles "$ZSH/oh-my-zsh.sh"

# NOTE: after load hook
sourcefiles "$DINNO_ZSH_DIR/after_load.zsh"
