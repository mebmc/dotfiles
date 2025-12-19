#!/usr/bin/env bash
set -euo pipefail

# If origin line contains https://, switch origin to SSH.
# Ensure "public" exists.

origin_line="$(jj git remote list | grep -E '^origin\b' || true)"
[[ -n "${origin_line}" ]] || { echo "error: origin remote not found" >&2; exit 1; }

if echo "${origin_line}" | grep -q 'https://'; then
  jj git remote set-url origin 'git@github.com:mebmc/dotfiles-private.git'
  echo "updated: origin -> git@github.com:mebmc/dotfiles-private.git"
else
  echo "ok: origin remote already uses SSH"
fi

if jj git remote list | grep -qE '^public\b'; then
  echo "ok: public remote already exists"
else
  jj git remote add public 'git@github.com:mebmc/dotfiles.git'
  echo "added: public -> git@github.com:mebmc/dotfiles.git"
fi

