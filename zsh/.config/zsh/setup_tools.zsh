#! /usr/bin/env bash

# INFO: Set starship
if cmd_exists starship; then
  eval "$(starship init zsh)"
fi

# INFO: Set Zoxide
if cmd_exists zoxide; then
  eval "$(zoxide init zsh)"
fi

# INFO: Set up fzf key bindings and fuzzy completion
if cmd_exists fzf; then
  eval "$(fzf --zsh)"
fi

# INFO: Atuin defaults to / for history search in vi normal mode.
if cmd_exists atuin; then
  eval "$(atuin init zsh)"
  bindkey -M vicmd '^R' atuin-search-vicmd
fi

# INFO: Hook direnv (https://direnv.net/)
if cmd_exists direnv; then
  eval "$(direnv hook zsh)"
fi

# INFO: FNM for nodejs
if cmd_exists fnm; then
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

# INFO: Set up just completion
if cmd_exists just; then
  eval "$(just --completions zsh)"
fi
