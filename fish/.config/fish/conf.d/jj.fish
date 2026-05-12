function j --wraps=jj --description 'alias j=jj'
  jj $argv
end
complete --erase --command j
complete --command j --wraps jj

function jj-next --wraps=jj --description 'Switch to next JJ commit'
  jj sw @+
end
complete --command jj-next --wraps jj

function jj-prev --wraps=jj --description 'Switch to previous JJ commit'
  jj sw @-
end
complete --command jj-prev --wraps jj
