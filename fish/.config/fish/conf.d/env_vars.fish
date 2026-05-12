set -gx XDG_CONFIG_HOME $HOME/.config
set -gx XDG_DATA_HOME $HOME/.local/share

#set -gx NODE_ENV dev

set -gx DAGGER_NO_NAG 1
set -gx DO_NOT_TRACK 1

set -gx FZF_DEFAULT_COMMAND fd --type f --strip-cwd-prefix
set -gx FZF_DEFAULT_OPTS_FILE $HOME/.config/fzf

set -gx ANSIBLE_DIFF_ALWAYS true
set -gx ANSIBLE_FORCE_COLOR true
set -gx ANSIBLE_VAULT_PASSWORD_FILE "$HOME/.private/ansible_vault/default"

set -gx STARSHIP_LOG error
