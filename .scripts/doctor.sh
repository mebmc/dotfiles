#!/usr/bin/env bash
set -euo pipefail

# doctor.sh — sanity checks for dev setup (macOS/Linux)
# Usage: ./doctor.sh

# ---------- helpers ----------
is_cmd() { command -v "$1" >/dev/null 2>&1; }

ok()   { printf 'OK   %s\n' "$*"; }
warn() { printf 'WARN %s\n' "$*"; }
bad()  { printf 'FAIL %s\n' "$*"; FAILED=1; }

section() { printf '\n== %s ==\n' "$*"; }

check_cmd() {
  local name="$1" bin="${2:-$1}"
  if is_cmd "$bin"; then
    ok "$name: $(command -v "$bin")"
  else
    bad "$name: missing"
  fi
}

check_any_cmd() {
  local label="$1"; shift
  local found=""
  for c in "$@"; do
    if is_cmd "$c"; then
      found="$c"
      break
    fi
  done
  if [[ -n "$found" ]]; then
    ok "$label: $(command -v "$found")"
  else
    bad "$label: missing (tried: $*)"
  fi
}

# ---------- OS/arch ----------
FAILED=0
OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
ARCH="$(uname -m)"
case "$OS" in
  darwin) OS_FAMILY="macos" ;;
  linux)  OS_FAMILY="linux" ;;
  *)      OS_FAMILY="unknown" ;;
esac

section "OS / arch"
ok "OS=$OS_FAMILY (raw: $OS)"
ok "ARCH=$ARCH"
export OS ARCH OS_FAMILY

# ---------- mise ----------
section "mise"
if is_cmd mise; then
  ok "mise: $(command -v mise)"
  # best-effort: show version and whether it's activated in this shell
  mise --version >/dev/null 2>&1 && ok "mise version: $(mise --version 2>/dev/null | head -n1)" || warn "mise version: couldn't read"
  if [[ -n "${MISE_SHELL:-}" ]]; then
    ok "mise shell activation: MISE_SHELL=$MISE_SHELL"
  else
    warn "mise shell activation: MISE_SHELL not set (might not be activated in this shell)"
  fi
else
  bad "mise: missing"
fi

# ---------- neovim ----------
section "neovim"
check_any_cmd "neovim" nvim

# ---------- ghostty ----------
section "ghostty"
if [[ "$OS_FAMILY" == "macos" ]]; then
  if [[ -d "/Applications/Ghostty.app" ]] || is_cmd ghostty; then
    ok "ghostty: installed (app and/or cli found)"
  else
    bad "ghostty: missing (expected /Applications/Ghostty.app or ghostty in PATH)"
  fi
  if [[ -d "${HOME}/Library/Application Support/com.mitchellh.ghostty" ]] || [[ -f "${HOME}/Library/Application Support/com.mitchellh.ghostty/config" ]]; then
    ok "ghostty config: present"
  else
    warn "ghostty config: not found (expected ~/Library/Application Support/com.mitchellh.ghostty/config)"
  fi
else
  if is_cmd ghostty; then
    ok "ghostty: $(command -v ghostty)"
  else
    warn "ghostty: not found in PATH (ok if you only use it on macOS)"
  fi
  if [[ -f "${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config" ]]; then
    ok "ghostty config: present (${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config)"
  else
    warn "ghostty config: not found (${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config)"
  fi
fi

# ---------- homebrew (macOS only) ----------
section "homebrew (macOS only)"
if [[ "$OS_FAMILY" == "macos" ]]; then
  if is_cmd brew; then
    ok "brew: $(command -v brew)"
    brew --version >/dev/null 2>&1 && ok "brew version: $(brew --version 2>/dev/null | head -n1)" || warn "brew version: couldn't read"
  else
    bad "brew: missing"
  fi
else
  ok "brew: skipped (not macOS)"
fi

# ---------- 1Password ----------
section "1Password"
if [[ "$OS_FAMILY" == "macos" ]]; then
  if [[ -d "/Applications/1Password.app" ]]; then
    ok "1Password app: /Applications/1Password.app"
  else
    bad "1Password app: missing (/Applications/1Password.app)"
  fi
else
  if is_cmd 1password || is_cmd 1password-cli || is_cmd op; then
    ok "1Password: some cli present (op/1password/1password-cli)"
  else
    warn "1Password: app/cli not detected (might be fine on headless boxes)"
  fi
fi

# ---------- commands ----------
section "commands"

check_cmd "ripgrep" rg
check_cmd "zoxide" zoxide
check_cmd "starship" starship
check_cmd "git-delta" delta
check_cmd "fish" fish
check_cmd "zsh" zsh
check_cmd "jj" jj
check_cmd "stow" stow
check_cmd "tmux" tmux
check_cmd "1Password CLI (op)" op

# build essentials (platform-specific)
section "build essentials"
if [[ "$OS_FAMILY" == "macos" ]]; then
  if xcode-select -p >/dev/null 2>&1; then
    ok "Xcode CLT: installed ($(xcode-select -p))"
  else
    bad "Xcode CLT: missing (run: xcode-select --install)"
  fi
  check_cmd "clang" clang
  check_cmd "make" make
else
  # Prefer dpkg/rpm/pacman detection if available; otherwise just check tools.
  if is_cmd dpkg-query; then
    if dpkg-query -W -f='${Status}\n' build-essential 2>/dev/null | grep -q "install ok installed"; then
      ok "build-essential package: installed"
    else
      bad "build-essential package: missing (apt: sudo apt-get install -y build-essential)"
    fi
  elif is_cmd rpm; then
    warn "build essentials: rpm-based system; verify gcc/make manually"
  elif is_cmd pacman; then
    warn "build essentials: arch-based system; verify base-devel manually"
  else
    warn "build essentials: unknown pkg manager; verifying toolchain binaries only"
  fi
  check_cmd "gcc (or clang)" gcc || true
  if ! is_cmd gcc && is_cmd clang; then ok "gcc (or clang): $(command -v clang)"; elif ! is_cmd gcc; then bad "gcc (or clang): missing"; fi
  check_cmd "make" make
  check_cmd "pkg-config" pkg-config
fi

# ---------- summary ----------
section "summary"
if [[ "$FAILED" -eq 0 ]]; then
  ok "All required checks passed."
  exit 0
else
  bad "Some checks failed."
  exit 1
fi

