function e3
    if test (count $argv) -ne 1
        echo "usage: e3 BUCKETNAME" >&2
        return 1
    end

    nvim oil-sss://$argv[1]/
end
