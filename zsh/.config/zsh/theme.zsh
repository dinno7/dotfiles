#!/usr/bin/env zsh

# Define colors
blue="#89B4FA"
cyan="#7dcfff"
green="#73daca"
magenta="#bb9af7"
red="#f7768e"
yellow="#e0af68"
background="#1a1b26"
foreground="#a9b1d6"

# Define prompt segments

# Function to get OS icon dynamically
function get_os_icon() {
  local os_icon=""

  if [[ -f /etc/os-release ]]; then
    local ID
    . /etc/os-release
    case "$ID" in
    arch) os_icon="" ;;   # Arch icon
    ubuntu) os_icon="" ;; # Ubuntu icon
    debian) os_icon="" ;; # Ubuntu icon
    esac
  fi

  if [[ -z "$os_icon" ]]; then
    case "$(uname -s)" in
    Linux*) os_icon="" ;;           # Generic Linux icon
    Darwin*) os_icon="" ;;          # macOS icon
    CYGWIN* | MINGW*) os_icon="" ;; # Windows icon (Cygwin/MinGW)
    esac
  fi

  echo "${os_icon:-}"
}

# Define prompt segments
_dinno_os_icon=$(get_os_icon)

function prompt_os() {
  echo "%F{$foreground}$_dinno_os_icon%f"
}

function prompt_user_host() {
  echo "%F{$blue}%n@%m%f"
}

function prompt_path() {
  echo "%F{$cyan}%~%f"
}

function prompt_git() {
  local branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
  if [[ -n $branch ]]; then
    echo "%F{$green} $branch%f"
  fi
}

function prompt_python() {
  if [[ -n $VIRTUAL_ENV ]]; then
    echo "%F{$yellow} ${VIRTUAL_ENV:t} > %f"
  fi
}

# Define main prompt
setopt prompt_subst
PROMPT='$(prompt_os) $(prompt_user_host) $(prompt_path) $(prompt_git)'$'\n''%(?.%F{$magenta}❯.%F{$red}❯)%f '

# Define right prompt
RPROMPT='$(prompt_python)'

# Define secondary prompt
PS2="%F{$magenta}❯❯ %f"
