#!/usr/bin/env zsh

if [[ -n "$TMUX" && -z "$DINNO_FETCH_SHOWN" ]]; then
  if [[ "$(tmux display-message -p -t "$TMUX_PANE" '#{server_sessions} #{session_windows} #{window_panes}' 2>/dev/null)" == "1 1 1" ]]; then
    if cmd_exists fastfetch; then
      fastfetch --logo "$DINNO_ZSH_LOGO"
    elif cmd_exists neofetch; then
      neofetch --source "$DINNO_ZSH_LOGO"
    else
      command cat "$DINNO_ZSH_LOGO"
    fi
    export DINNO_FETCH_SHOWN=true
  fi
fi

# INFO: load main parts
# envs load again to do not overwritten with other apps
sourcefiles "$DINNO_ZSH_DIR/dynamic_envs.zsh" "$DINNO_ZSH_DIR/functions.zsh" "$DINNO_ZSH_DIR/aliases.zsh" "$DINNO_ZSH_DIR/setup_tools.zsh"

# INFO: Bind after Oh My Zsh and zsh-vi-mode select their keymaps.
autoload -Uz edit-command-line
zle -N edit-command-line
for keymap in emacs viins vicmd; do
  bindkey -M "$keymap" '\ee' edit-command-line
  bindkey -M "$keymap" '\eq' push-line-or-edit
done
unset keymap

_accept-or-complete() {
  if [[ -n "$POSTDISPLAY" ]] && (( $+functions[_zsh_autosuggest_widget_partial_accept] )); then
    # Deferred plugins can wrap the word movement twice and duplicate the hint.
    _zsh_autosuggest_widget_partial_accept .emacs-forward-word
  elif cmd_exists fzf && (( $+widgets[fzf-tab-complete] )); then
    zle fzf-tab-complete
  else
    zle expand-or-complete
  fi
}
zle -N _accept-or-complete

# Fast Syntax Highlighting rebuilds the regions after Tab accepts a word.
_restore-suggestion-highlight() {
  (($+functions[_zsh_autosuggest_highlight_apply])) || return 0
  _zsh_autosuggest_highlight_reset
  _zsh_autosuggest_highlight_apply
}
autoload -Uz add-zle-hook-widget
add-zle-hook-widget line-pre-redraw _restore-suggestion-highlight

completion_widget=expand-or-complete
if (( $+widgets[fzf-completion] )); then
  completion_widget=fzf-completion
elif cmd_exists fzf && (( $+widgets[fzf-tab-complete] )); then
  completion_widget=fzf-tab-complete
fi
for keymap in emacs viins; do
  bindkey -M "$keymap" '^@' "$completion_widget"
  bindkey -M "$keymap" '^I' _accept-or-complete
  bindkey -M "$keymap" '\ea' end-of-line
  bindkey -M "$keymap" -s '\el' '\eq ll\n'
done
unset keymap completion_widget
