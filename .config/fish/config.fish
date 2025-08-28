# -----------------------------------------------------------------------------
# Fish config
# -----------------------------------------------------------------------------

set -g PATH "/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"

# set -g PATH "$HOME/.nix-profile/bin:/opt/homebrew/bin:/opt/homebrew/opt/coreutils/libexec/gnubin:/home/linuxbrew/.linuxbrew/bin:/home/linuxbrew/.linuxbrew/sbin:/mnt/c/Windows/System32/OpenSSH:$HOME/.local/bin:$HOME/.scripts:$HOME/go/bin:$HOME/.cargo/bin:$HOME/.npm-packages:$HOME/.ghcup/bin:/usr/share/bcc/tools:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"


# -----------------------------------------------------------------------------
# PATH tweaks (once; avoid running heavy stuff on every shell)
# -----------------------------------------------------------------------------

if test -d $HOME/.nix-profile/bin
    fish_add_path -g $HOME/.nix-profile/bin
end
if test -d /home/linuxbrew/.linuxbrew/bin
    fish_add_path -g /home/linuxbrew/.linuxbrew/bin
end
if test -d /opt/homebrew/bin
    fish_add_path -g /opt/homebrew/bin
end
if test -d /opt/homebrew/opt/coreutils/libexec/gnubin
    fish_add_path -g /opt/homebrew/opt/coreutils/libexec/gnubin
end
if test -d $HOME/.local/share/mise/shims
    fish_add_path -g $HOME/.local/share/mise/shims
end
fish_add_path -g $HOME/.local/bin
fish_add_path -g $HOME/.scripts

# -----------------------------------------------------------------------------
# Interactive guard: nothing below runs for non-interactive
# -----------------------------------------------------------------------------

status is-interactive; or exit

# -----------------------------------------------------------------------------
# Setup prompt
# -----------------------------------------------------------------------------

function starship_transient_prompt_func
  starship module character
end
starship init fish | source
enable_transience

set -g fish_greeting

if type -q direnv
  direnv hook fish | source
end

if type -q zoxide
  zoxide init --cmd cd fish | source
end

set -g FZF_DEFAULT_COMMAND fd --type f --strip-cwd-prefix
set -g FZF_DEFAULT_OPTS_FILE $HOME/.config/fzf

set -g ANSIBLE_DIFF_ALWAYS true
set -g ANSIBLE_FORCE_COLOR true
set -g ANSIBLE_VAULT_PASSWORD_FILE "$HOME/.private/ansible_vault/default"
