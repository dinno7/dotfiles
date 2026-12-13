#! /usr/bin/env bash

if [ -n "$TMUX" ]; then
  if [[ "$(tmux display-message -p -t "$TMUX_PANE" '#{server_sessions} #{session_windows} #{window_panes}' 2>/dev/null)" == "1 1 1" ]]; then
    if cmd_exists fastfetch; then
      fastfetch --logo "$DINNO_ZSH_LOGO"
    elif cmd_exists neofetch; then
      neofetch --source "$DINNO_ZSH_LOGO"
    else
      command cat "$DINNO_ZSH_LOGO"
    fi
  fi
fi

# NOTE: load main parts
# envs load again to do not overwritten with other apps
sourcefiles "$DINNO_ZSH_DIR/dynamic_envs.zsh" "$DINNO_ZSH_DIR/functions.zsh" "$DINNO_ZSH_DIR/aliases.zsh" "$DINNO_ZSH_DIR/setup_tools.zsh"
