function cluster
    set -l SELECTED_CLUSTER (kubectl config get-contexts -o name \
        | fzf --prompt="Select Kubernetes Cluster: " --height="30%" --query="$argv[1]" --select-1)

    if test -n "$SELECTED_CLUSTER"
        kubectl config use-context "$SELECTED_CLUSTER"
    end
end
