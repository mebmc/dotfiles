function u --wraps=jjui --description 'alias u=jjui'
    if test (count $argv) -gt 0
        jjui $argv
    else
        jjui -r "ancestors(trunk()..@, 15) | (@..trunk() & ancestors(trunk(), 13)) | @:: | fork_point(trunk() | @)"
    end
end
