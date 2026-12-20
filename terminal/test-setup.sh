#!/usr/bin/env bash
# Runs setup-terminal.sh in a scratch HOME and asserts links and backups.
set -euo pipefail
REPO=$(cd "$(dirname "$0")/.." && pwd)
H=$(mktemp -d)
fail() { echo "FAIL: $*" >&2; exit 1; }
mkdir -p "$H/.config/alacritty/themes/themes"
touch "$H/.config/alacritty/themes/themes/everforest_dark_hard.toml"
echo old > "$H/.config/alacritty/alacritty.toml"

HOME=$H "$REPO/setup-terminal.sh" --no-install >/dev/null
for t in "$H"/.config/{alacritty/alacritty.toml,zellij/config.kdl,zellij/layouts/ai.kdl,starship.toml} "$H"/.zshrc "$H"/.zprofile; do
  [ -L "$t" ] || fail "$t not a symlink"
  case $(readlink "$t") in "$REPO"/terminal/*) ;; *) fail "$t not into repo" ;; esac
done
set -- "$H"/.config/alacritty/alacritty.toml.bak.*
[ -e "$1" ] && grep -q old "$1" || fail "backup missing or wrong"

HOME=$H "$REPO/setup-terminal.sh" --no-install >/dev/null
set -- "$H"/.config/alacritty/alacritty.toml.bak.*
[ $# -eq 1 ] || fail "second run created a new backup"
echo "PASS"
