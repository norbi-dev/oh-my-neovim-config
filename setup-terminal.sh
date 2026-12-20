#!/usr/bin/env bash
# Sets up Alacritty + Zellij for this Neovim config (macOS, Homebrew). Idempotent.
set -euo pipefail

REPO=$(cd "$(dirname "$0")" && pwd)
CFG="$HOME/.config"
THEME="$CFG/alacritty/themes/themes/everforest_dark_hard.toml"

step() { echo "==> $*"; }

font_present() {
  [ -e "$HOME/Library/Fonts/JetBrainsMonoNerdFont-Regular.ttf" ] ||
    [ -e /Library/Fonts/JetBrainsMonoNerdFont-Regular.ttf ]
}

install_tools() {
  local formulae=() casks=()
  command -v zellij >/dev/null || formulae+=(zellij)
  command -v nvim >/dev/null || formulae+=(neovim)
  { [ -d /Applications/Alacritty.app ] || command -v alacritty >/dev/null; } || casks+=(alacritty)
  font_present || casks+=(font-jetbrains-mono-nerd-font)
  if ! command -v brew >/dev/null; then
    echo "warning: brew not found; install manually: ${formulae[*]-} ${casks[*]-}"
    return
  fi
  [ ${#formulae[@]} -eq 0 ] || brew install "${formulae[@]}"
  [ ${#casks[@]} -eq 0 ] || brew install --cask "${casks[@]}"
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
NEXT
}

[ "${1:-}" = --no-install ] || { step "Installing tools"; install_tools; }
step "Theme"; install_theme
step "Linking configs"
link "$REPO/terminal/alacritty.toml" "$CFG/alacritty/alacritty.toml"
link "$REPO/terminal/zellij/config.kdl" "$CFG/zellij/config.kdl"
link "$REPO/terminal/zellij/layouts/ai.kdl" "$CFG/zellij/layouts/ai.kdl"
step "Validating"; validate
next_steps
