function pi --wraps=pi --description 'alias pi=pi --tools read,write,edit,grep,find,ls'
  command pi --tools read,write,edit,grep,find,ls $argv
end
