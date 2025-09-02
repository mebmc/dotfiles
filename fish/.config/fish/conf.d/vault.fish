# alias: clear ANSIBLE vault env
alias clear-vault='set -e ANSIBLE_VAULT_PASSWORD_FILE'

# function: pick a vault file (or clear it)
function vault
    set -l vault_dir ~/.private/ansible_vault
    set -l SELECTED_VAULT (begin
        if test -d $vault_dir
            find $vault_dir -type f
        end
        echo "[clear]"
    end | fzf --prompt="Select Ansible vault: " --height="30%" --query="$argv[1]" --select-1)

    if test -n "$SELECTED_VAULT"
        if test "$SELECTED_VAULT" != "[clear]"
            set -gx ANSIBLE_VAULT_PASSWORD_FILE "$SELECTED_VAULT"
        else
            set -e ANSIBLE_VAULT_PASSWORD_FILE
        end
    end
end
