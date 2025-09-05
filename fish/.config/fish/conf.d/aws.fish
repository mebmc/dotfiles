# alias: clear AWS profile
alias clear-profile='set -e AWS_PROFILE'

# function: fuzzy-pick an AWS profile (or clear it)
function profile
    # build the candidate list: all profiles + a [clear] option, then fzf
    set -l SELECTED_PROFILE (begin
        aws configure list-profiles
        echo "[clear]"
    end | fzf --prompt="Select AWS Profile: " --height="30%" --query="$argv[1]" --select-1)

    if test -n "$SELECTED_PROFILE"
        if test "$SELECTED_PROFILE" != "[clear]"
            set -gx AWS_PROFILE "$SELECTED_PROFILE"
        else
            set -e AWS_PROFILE
        end
    end
end

# alias: sso login
alias sso='AWS_PROFILE=work-live aws sso login'

# alias: start ssm session
alias ssm='aws ssm start-session --target'
