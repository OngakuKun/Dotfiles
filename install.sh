#!/bin/sh
# Bootstrap chezmoi on a new machine, then apply these dotfiles.
set -eu

REPO=${1:-git@github.com:OngakuKun/Dotfiles.git}

if ! command -v chezmoi >/dev/null 2>&1; then
  echo "chezmoi is missing – install it first (Arch: sudo pacman -S chezmoi)" >&2
  exit 1
fi

chezmoi init --apply "$REPO"
