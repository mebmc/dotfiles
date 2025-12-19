#!/usr/bin/env bash
set -euo pipefail

dest="$HOME/.tmux/plugins/tpm"
repo="https://github.com/tmux-plugins/tpm.git"

if [[ -d "$dest/.git" ]]; then
    echo "tmux plugin manager already installed at $dest"
    exit 0
fi

echo "Installing tmux plugin manager to $dest"

mkdir -p "$(dirname "$dest")"
git clone --depth 1 "$repo" "$dest"
