function root --description 'cd to repo root (ancestor with .jj or .git); fail if reaching $HOME'
    set -l dir (pwd)
    set -l home $HOME

    while true
        if test -d "$dir/.jj" -o -e "$dir/.git"
            cd "$dir"
            return 0
        end

        if test "$dir" = "$home"
            echo ",base: reached home without finding .jj or .git" >&2
            return 1
        end

        set -l parent (command dirname -- "$dir")
        if test "$parent" = "$dir"
            echo ",base: reached filesystem root without finding .jj or .git" >&2
            return 1
        end
        set dir $parent
    end
end
