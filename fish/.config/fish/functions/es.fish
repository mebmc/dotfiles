function es
    if test (count $argv) -ne 1
        echo "usage: es HOST" >&2
        return 1
    end

    nvim "oil-ssh://$argv[1]/"
end
