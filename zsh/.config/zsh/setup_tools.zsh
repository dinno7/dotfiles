#!/usr/bin/env zsh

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
  if [[ ${commands[fzf]:A} == /usr/bin/fzf && -r /usr/share/fzf/key-bindings.zsh && -r /usr/share/fzf/completion.zsh ]]; then
    source /usr/share/fzf/key-bindings.zsh
    source /usr/share/fzf/completion.zsh
  else
    eval "$(fzf --zsh)"
  fi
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
if cmd_exists just && [[ -z "${_comps[just]}" ]]; then
  eval "$(just --completions zsh)"
fi
