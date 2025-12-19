#!/usr/bin/env bash
set -euo pipefail

install_mise_apt() {
  local arch keyring list repo

  arch="$(dpkg --print-architecture)"            # e.g. amd64/arm64
  keyring="/etc/apt/keyrings/mise-archive-keyring.pub"
  list="/etc/apt/sources.list.d/mise.list"
  repo="deb [signed-by=${keyring} arch=${arch}] https://mise.jdx.dev/deb stable main"

  sudo apt-get update -y
  sudo apt-get install -y --no-install-recommends ca-certificates curl

  sudo install -d -m 0755 /etc/apt/keyrings

  if [[ ! -s "$keyring" ]]; then
    curl -fsSL https://mise.jdx.dev/gpg-key.pub | sudo tee "$keyring" >/dev/null
  fi

  if [[ ! -f "$list" ]] || [[ "$(sudo cat "$list" 2>/dev/null || true)" != "$repo" ]]; then
    printf '%s\n' "$repo" | sudo tee "$list" >/dev/null
  fi

  sudo apt-get update -y
  sudo apt-get install -y mise
}

command -v mise >/dev/null 2>&1 || install_mise_apt

