#! /usr/bin/env bash

set -euo pipefail
shopt -s nullglob

# INFO: Always work from the repo root, no matter where the script is run from
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

NC='\033[0m'
BLUE='\033[0;34m'
YELLOW='\e[33m'
BOLD_BLUE='\033[1;34m'
BOLD_GREEN='\033[1;32m'
BOLD_RED='\033[1;31m'

echo_info_bold() {
  echo -e "[INFO] - ${BOLD_BLUE}$*${NC}"
}
echo_info() {
  echo -e "[INFO] - ${BLUE}$*${NC}"
}
echo_warn() {
  echo -e "[WARN] - ${YELLOW}$*${NC}"
}
echo_success() {
  echo -e "[INFO] - ${BOLD_GREEN}$*${NC}"
}
echo_error() {
  echo -e "[ERROR] - ${BOLD_RED}$*${NC}"
}

function cmd_exists() {
  command -v "$1" >/dev/null 2>&1
}

get_bool() {
  local prompt="$1"
  local ans
  read -r -p "${prompt}[y/n] " ans
  ans="${ans,,}"
  [ "$ans" == "y" ]
}

ensure_stow_installed() {
  # Check if stow is installed
  echo_info "Checking stow existence..."
  if cmd_exists stow; then
    echo_info "stow is already installed."
  else
    echo_info "stow is not installed"
    echo_info "Checking your OS..."
    # Determine the OS and install stow accordingly
    if [ -f /etc/debian_version ]; then
      echo_info "Detected Debian-based system. Installing stow..."
      sudo apt update && sudo apt install -y stow
    elif [ -f /etc/arch-release ]; then
      echo_info "Detected Arch-based system. Installing stow..."
      sudo pacman -Syu stow
    else
      echo_error "Unsupported OS. Please install stow manually then try again"
      exit 1
    fi
  fi
}

module_is_installed() {
  case "$1" in
  hyprland) cmd_exists Hyprland ;;
  bat) cmd_exists bat || cmd_exists batcat ;;
  gh-dash) cmd_exists gh-dash || { cmd_exists gh && [[ -x "${XDG_DATA_HOME:-$HOME/.local/share}/gh/extensions/gh-dash/gh-dash" ]]; } ;;
  *) cmd_exists "$1" ;;
  esac
}

stow_modules() {
  local action="$1" dir module
  local -a modules=() extra_modules=()

  for dir in */; do
    module="${dir%/}"
    [[ "$module" == "_" ]] && continue
    if [[ "$action" == "-D" ]] || module_is_installed "$module"; then
      modules+=("$module")
    else
      echo_warn "$module is not installed - [ignored]"
    fi
  done

  if ((${#modules[@]})); then
    stow --target="$HOME" "$action" "${modules[@]}"
    echo_success "Processed modules: ${modules[*]}"
  fi

  for dir in _/*/; do
    module="${dir%/}"
    extra_modules+=("${module#_/}")
  done
  if ((${#extra_modules[@]})); then
    stow --target="$HOME" --dir="./_" "$action" "${extra_modules[@]}"
    echo_success "Processed modules: ${extra_modules[*]}"
  fi
}

install_yay() (
  local clone_path
  clone_path="$(mktemp -d)"
  trap 'rm -rf -- "$clone_path"' EXIT
  git clone https://aur.archlinux.org/yay.git "$clone_path"
  cd "$clone_path"
  makepkg -si
  yay -Y --gendb
  yay -Y --devel --save
)

pkgs=("openssh" "pipewire" "wireplumber" "pipewire-audio" "pipewire-pulse" "pipewire-alsa" "pipewire-jack" "pavucontrol" "alacritty" "zsh" "zsh-antidote" "git" "gh" "base" "base-devel" "wget" "curl" "tmux" "sesh-bin" "neovim" "ncdu" "man-db" "man-pages" "less" "vim" "stow" "rsync" "reflector" "starship" "vlc" "vlc-plugins-all" "zoxide" "lazygit" "bat" "btop" "docker" "docker-compose" "docker-buildx" "yazi" "lsd" "ripgrep" "fd" "fzf" "unzip" "unrar" "tree" "tree-sitter-cli" "dnsutils" "netcat" "just" "xclip" "xh" "uv" "obsidian" "jq" "jless" "atuin" "dust" "viddy" "git-delta" "diffnav" "fnm" "fastfetch" "ark" "7zip" "google-chrome" "noto-fonts" "noto-fonts-cjk" "noto-fonts-emoji" "ttf-jetbrains-mono-nerd" "lazydocker" "lazyssh-bin" "lazysql-bin" "throne-bin" "telegram-desktop-bin" "opencode" "localsend-bin" "git-open" "bruno-bin" "visual-studio-code-bin")
hyprlandPkgs=("hyprland" "noctalia" "wl-clipboard" "cliphist" "grim" "slurp" "hyprshutdown" "socat" "xdg-desktop-portal-hyprland" "hyprpolkitagent" "ly" "mako" "qt5-wayland" "qt6-wayland" "playerctl" "brightnessctl" "nwg-look" "gnome-themes-extra" "qt6ct" "bibata-cursor-theme" "hypridle" "gnome-keyring" "bluez" "bluez-utils")
install_dependencies() {
  if [[ ! -f /etc/arch-release ]]; then
    echo_error "Automatic dependency installation requires Arch Linux."
    return 1
  fi
  if cmd_exists reflector && get_bool "Do you want update mirrors?"; then
    echo_info "Getting the 20 fastest mirrors..."
    sudo cp /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.bak
    sudo reflector --fastest 20 --download-timeout 1 --thread 10 --save /etc/pacman.d/mirrorlist
  fi

  if ! cmd_exists yay; then
    echo_info "Installing yay..."
    sudo pacman -Syu --needed --noconfirm base-devel git
    install_yay
    echo_info "yay installed"
  fi
  yay -Syu --needed --noconfirm "${pkgs[@]}"

  if get_bool "Do you want to install the Hyprland packages?"; then
    yay -S --needed --noconfirm "${hyprlandPkgs[@]}"
  fi
  fc-cache

  # TODO:
  # install antidote
  # install tmux tpm
}

echo_info_bold "Please select one of the below options"
subCommands=("Stow all" "Unstow all" "Install Dependencies" "Exit")
select subcmd in "${subCommands[@]}"; do
  case "$subcmd" in
  "Stow all")
    ensure_stow_installed
    echo "-----------------"
    stow_modules -S
    if cmd_exists bat; then
      bat cache --build
    elif cmd_exists batcat; then
      batcat cache --build
    fi
    exit 0
    ;;
  "Unstow all")
    ensure_stow_installed
    echo "-----------------"
    stow_modules -D
    exit 0
    ;;
  "Install Dependencies")
    echo "-----------------"
    install_dependencies
    exit 0
    ;;
  "Exit")
    exit 0
    ;;
  "")
    echo_error "Not valid option, please choose currect option"
    ;;
  esac
done
