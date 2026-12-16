#!/bin/sh
# Set up a fresh Ubuntu machine from these dotfiles with mise bootstrap.
# Usage: sh bootstrap.sh [dotfile_group ...]   (default: common)
set -eu

repo=https://github.com/ale-alfaro/dotfiles.git
dots="$HOME/dotfiles"
cfg="$dots/common/.config/mise"

if ! command -v git >/dev/null || ! command -v curl >/dev/null; then
  sudo apt-get update && sudo apt-get install -y git curl
fi
command -v mise >/dev/null || curl -fsSL https://mise.run | sh
export PATH="$HOME/.local/bin:$PATH"

[ -d "$dots" ] || git clone "$repo" "$dots"

mkdir -p "$HOME/.config"
[ -e "$HOME/.config/mise" ] || ln -s "$cfg" "$HOME/.config/mise"

if [ ! -e "$cfg/config.local.toml" ]; then
  groups=$(printf '"%s", ' "${@:-common}")
  printf '[bootstrap]\ndotfile_groups = [%s]\n' "$groups" >"$cfg/config.local.toml"
fi

mise bootstrap --dry-run
mise bootstrap
