# -----------------------------------------------------------------------------
# Fish config
# -----------------------------------------------------------------------------

# /mnt/c/Windows/System32/OpenSSH
# $HOME/.ghcup/bin
# /usr/share/bcc/tools

# -----------------------------------------------------------------------------
# PATH tweaks
#
# Don't reset PATH: it would drop entries inherited from the parent process
# and /etc/paths.d. Don't use `--move` either: nested shells inherit an
# already-ordered PATH, and moving these ahead of mise's tool paths breaks
# `mise activate` (it won't re-prepend paths it thinks it already added).
# fish_add_path skips directories that don't exist. First entry wins.
# -----------------------------------------------------------------------------

set -gx PNPM_HOME $HOME/.pnpm-store

fish_add_path --global \
    $HOME/.scripts \
    $HOME/.local/bin \
    $HOME/.local/share/mise/shims \
    /mise/shims \
    $HOME/.docker/bin \
    /opt/homebrew/opt/coreutils/libexec/gnubin \
    /opt/homebrew/bin \
    /opt/homebrew/sbin \
    /home/linuxbrew/.linuxbrew/bin \
    /home/linuxbrew/.linuxbrew/sbin \
    $HOME/.nix-profile/bin \
    $HOME/go/bin \
    $HOME/.cargo/bin \
    $HOME/.npm-packages \
    $PNPM_HOME

# Docker Desktop and LM Studio CLI (their installers may re-add PATH lines to
# this file; they're handled here, so remove any duplicates they add)
fish_add_path --path --append $HOME/.docker/bin $HOME/.lmstudio/bin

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

if type -q atuin
    atuin init fish --disable-up-arrow | source
end

# -----------------------------------------------------------------------------
# 1password
# -----------------------------------------------------------------------------

function _set_1password_agent
    if test -d "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/"
        set -gx SSH_AUTH_SOCK "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
    else if test -d "$HOME/.1password/"
        set -gx SSH_AUTH_SOCK "$HOME/.1password/agent.sock"
    else if test -d /mnt/c/Windows/System32/OpenSSH/
        # TODO: Improve Windows WSL support
        # alias ssh "/mnt/c/Windows/System32/OpenSSH/ssh.exe"
        # alias ssh-add "/mnt/c/Windows/System32/OpenSSH/ssh-add.exe"
        # else
        #   echo "Failed to find 1password SSH"
    end
end

function _load_op_plugins
    if type -q op
        if test ! -e "$OP_PLUGIN_ALIASES_SOURCED"
            if test -f "$HOME/.config/op/plugins.sh"
                source "$HOME/.config/op/plugins.sh"
            end
        end
    end
end

if test -z "$SSH_CLIENT"
    _set_1password_agent
end
_load_op_plugins

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# -----------------------------------------------------------------------------
# mise
# -----------------------------------------------------------------------------

# Clear the PATH snapshot inherited from a parent shell. mise treats anything
# not in it as added after activation and keeps it ahead of its tools, which
# would put Homebrew, gnubin, etc. in front of mise-managed node, python, ...
set -e __MISE_ORIG_PATH
mise activate fish | source
