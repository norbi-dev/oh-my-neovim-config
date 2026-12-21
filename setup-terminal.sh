#!/usr/bin/env bash
# Sets up Alacritty + Zellij + zsh/Starship for this Neovim config. Idempotent.
# Installs with Homebrew on macOS, or pacman on Arch/Manjaro.
set -euo pipefail

REPO=$(cd "$(dirname "$0")" && pwd)
CFG="$HOME/.config"
THEME="$CFG/alacritty/themes/themes/everforest_dark_hard.toml"

step() { echo "==> $*"; }

font_present() {
  [ -e "$HOME/Library/Fonts/JetBrainsMonoNerdFont-Regular.ttf" ] ||
    [ -e /Library/Fonts/JetBrainsMonoNerdFont-Regular.ttf ] ||
    { command -v fc-list >/dev/null && fc-list : family | grep -F "JetBrainsMono Nerd Font" >/dev/null; }
}

install_tools() {
  if command -v pacman >/dev/null; then install_tools_pacman; else install_tools_brew; fi
}

install_tools_pacman() {
  local pkgs=() c
  for c in zellij alacritty starship fzf podman; do command -v "$c" >/dev/null || pkgs+=("$c"); done
  command -v nvim >/dev/null || pkgs+=(neovim)
  for c in zsh-autosuggestions zsh-syntax-highlighting; do
    pacman -Q "$c" >/dev/null 2>&1 || pkgs+=("$c")
  done
  font_present || pkgs+=(ttf-jetbrains-mono-nerd)
  [ ${#pkgs[@]} -eq 0 ] || sudo pacman -S --needed "${pkgs[@]}"
}

install_tools_brew() {
  local formulae=() casks=()
  command -v zellij >/dev/null || formulae+=(zellij)
  command -v nvim >/dev/null || formulae+=(neovim)
  { [ -d /Applications/Alacritty.app ] || command -v alacritty >/dev/null; } || casks+=(alacritty)
  local c
  for c in starship fzf podman; do command -v "$c" >/dev/null || formulae+=("$c"); done
  for c in zsh-autosuggestions zsh-syntax-highlighting; do
    if command -v brew >/dev/null; then
      brew list --versions "$c" >/dev/null 2>&1 || formulae+=("$c")
    else
      formulae+=("$c")
    fi
  done
  font_present || casks+=(font-jetbrains-mono-nerd-font)
  if ! command -v brew >/dev/null; then
    echo "warning: brew not found; install manually: ${formulae[*]-} ${casks[*]-}"
    return
  fi
  [ ${#formulae[@]} -eq 0 ] || brew install "${formulae[@]}"
  [ ${#casks[@]} -eq 0 ] || brew install --cask "${casks[@]}"
}

install_ohmyzsh() {
  [ -d "$HOME/.oh-my-zsh" ] ||
    git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh "$HOME/.oh-my-zsh"
}

install_theme() {
  if [ -e "$THEME" ]; then return; fi
  if [ -d "$CFG/alacritty/themes" ]; then
    echo "warning: $CFG/alacritty/themes exists without everforest_dark_hard; skipping clone"
    return
  fi
  git clone --depth 1 https://github.com/alacritty/alacritty-theme "$CFG/alacritty/themes"
}

link() {
  local src=$1 dst=$2
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then echo "ok $dst"; return; fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "$dst.bak.$(date +%Y%m%d-%H%M%S)"
    echo "backed up to $dst.bak.*"
  fi
  ln -s "$src" "$dst"
  echo "linked $dst"
}

validate() {
  if command -v zellij >/dev/null; then
    zellij --config "$REPO/terminal/zellij/config.kdl" setup --check >/dev/null
  fi
  if command -v zsh >/dev/null; then zsh -n "$REPO/terminal/zsh/zshrc"; fi
  if command -v nvim >/dev/null && [ "$(git config --global diff.tool || true)" != nvimdiff ]; then
    echo "hint: git config --global diff.tool nvimdiff"
  fi
}

next_steps() {
  cat <<NEXT
Next steps:
  1. Restart Alacritty; it auto-attaches the 'main' Zellij session.
  2. Alt g unlocks Zellij.
  3. In a project: zellij action new-tab --layout ai --cwd "\$PWD"
  4. Register the neovim MCP server:
     claude mcp add -s user neovim -e NVIM_SOCKET_PATH=$HOME/.cache/nvim/mcp.sock -- npx -y mcp-neovim-server@0.5.5
  5. Copy ~/.zsh_history from the old machine to keep command history.
     Machine-only settings and secrets go in ~/.zshrc.local.
NEXT
}

[ "${1:-}" = --no-install ] || { step "Installing tools"; install_tools; step "Oh My Zsh"; install_ohmyzsh; }
step "Theme"; install_theme
step "Linking configs"
link "$REPO/terminal/alacritty.toml" "$CFG/alacritty/alacritty.toml"
link "$REPO/terminal/zellij/config.kdl" "$CFG/zellij/config.kdl"
link "$REPO/terminal/zellij/layouts/ai.kdl" "$CFG/zellij/layouts/ai.kdl"
link "$REPO/terminal/zsh/zshrc" "$HOME/.zshrc"
link "$REPO/terminal/zsh/zprofile" "$HOME/.zprofile"
link "$REPO/terminal/starship.toml" "$CFG/starship.toml"
step "Validating"; validate
next_steps
