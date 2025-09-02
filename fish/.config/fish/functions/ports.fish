function ports
    echo $argv[1]
    if test -z "$argv[1]"
        lsof -i -nP | grep LISTEN
    else
        lsof -i -nP | grep LISTEN | grep -- "$argv[1]"
    end
end
