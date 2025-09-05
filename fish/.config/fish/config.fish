# -----------------------------------------------------------------------------
# Fish config
# -----------------------------------------------------------------------------

set -g PATH "/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"

# /mnt/c/Windows/System32/OpenSSH
# $HOME/.ghcup/bin
# /usr/share/bcc/tools


# -----------------------------------------------------------------------------
# PATH tweaks (once; avoid running heavy stuff on every shell)
# -----------------------------------------------------------------------------

set -gx PNPM_HOME $HOME/.pnpm-store
if not string match -q -- $PNPM_HOME $PATH
  if test -d $HOME/.pnpm-store
    fish_add_path -g $HOME/.pnpm-store
  end
end

if test -d $HOME/.npm-packages
    fish_add_path -g $HOME/.npm-packages
end
if test -d $HOME/.cargo/bin
    fish_add_path -g $HOME/.cargo/bin
end
if test -d $HOME/go/bin
    fish_add_path -g $HOME/go/bin
end
if test -d $HOME/.nix-profile/bin
    fish_add_path -g $HOME/.nix-profile/bin
end
if test -d /home/linuxbrew/.linuxbrew/sbin
    fish_add_path -g /home/linuxbrew/.linuxbrew/sbin
end
if test -d /home/linuxbrew/.linuxbrew/bin
    fish_add_path -g /home/linuxbrew/.linuxbrew/bin
end
if test -d /opt/homebrew/sbin
    fish_add_path -g /opt/homebrew/sbin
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
if test -d /mise/shims
    fish_add_path -g /mise/shims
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

if type -q atuin
  atuin init fish --disable-up-arrow | source
end


set -g FZF_DEFAULT_COMMAND fd --type f --strip-cwd-prefix
set -g FZF_DEFAULT_OPTS_FILE $HOME/.config/fzf

set -g ANSIBLE_DIFF_ALWAYS true
set -g ANSIBLE_FORCE_COLOR true
set -g ANSIBLE_VAULT_PASSWORD_FILE "$HOME/.private/ansible_vault/default"

set -g STARSHIP_LOG error

# -----------------------------------------------------------------------------
# 1password
# -----------------------------------------------------------------------------

function _set_1password_agent
    if test -d "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/"
        set -gx SSH_AUTH_SOCK "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
    else if test -d "$HOME/.1password/"
        set -gx SSH_AUTH_SOCK "$HOME/.1password/agent.sock"
    else if test -d "/mnt/c/Windows/System32/OpenSSH/"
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

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/bmc/.lmstudio/bin
# End of LM Studio CLI section
