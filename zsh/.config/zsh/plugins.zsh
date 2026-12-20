antidote_dir="${ANTIDOTE_DIR:-${ZDOTDIR:-$HOME}/.antidote}"
[[ -r "$antidote_dir/functions/antidote" ]] || antidote_dir=/usr/share/zsh-antidote
if [[ ! -r "$antidote_dir/functions/antidote" ]]; then
  print -u2 'Install Antidote or point ANTIDOTE_DIR at its installation directory.'
  unset antidote_dir
  return 1
fi

typeset -gU fpath
fpath=("$antidote_dir/functions" $fpath)
unset antidote_dir
autoload -Uz antidote

ZSH_CACHE_DIR="${ZSH_CACHE_DIR:-$XDG_CACHE_HOME/zsh-antidote}"
SHORT_HOST="${HOST%%.*}"
ZSH_COMPDUMP="${ZSH_COMPDUMP:-$ZSH_CACHE_DIR/.zcompdump-$SHORT_HOST-$ZSH_VERSION}"
[[ -d "$ZSH_CACHE_DIR/completions" ]] || command mkdir -p -- "$ZSH_CACHE_DIR/completions" || return 1
zstyle ':antidote:fpath' rule prepend
zstyle ':antidote:bundle' file "$DINNO_ZSH_DIR/plugins.txt"
zstyle ':antidote:static' file "$ZSH_CACHE_DIR/plugins.zsh"

function dinno_init_omz_defaults() {
  # The manifest puts the managed Oh My Zsh checkout first for this hook.
  export ZSH="$fpath[1]"
  fpath[1,1]=("$ZSH"/{functions,completions} "$ZSH_CACHE_DIR/completions")
  autoload -Uz compinit
  if [[ -f "$ZSH_COMPDUMP" && "$ZSH_CACHE_DIR/plugins.zsh" -nt "$ZSH_COMPDUMP" ]]; then
    # A plugin swap can change completions without changing the file count.
    compinit -i -d "$ZSH_COMPDUMP" -D && compdump
  else
    compinit -i -d "$ZSH_COMPDUMP"
  fi || return 1

  local library
  for library in "$ZSH"/lib/*.zsh; do
    [[ ${library:t} == (cli|compfix).zsh ]] || source "$library"
  done
  unfunction uninstall_oh_my_zsh upgrade_oh_my_zsh
}

antidote load || return 1
if ! cmd_exists fzf && (( $+functions[disable-fzf-tab] )); then
  disable-fzf-tab
fi
[[ -z "$LS_COLORS" ]] || zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
