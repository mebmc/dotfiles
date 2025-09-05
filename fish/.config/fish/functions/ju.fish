function ju --wraps=jjui --description 'alias ju=jjui'
  if test (count $argv) -gt 0
    jjui $argv
  else
    jjui -r "ancestors(trunk()..@, 5) | (@..trunk() & ancestors(trunk(), 3)) | @:: | fork_point(trunk() | @)"
  end
end
