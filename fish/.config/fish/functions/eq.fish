function eq --wraps=nvim --description 'alias eq=nvim -q'
  # nvim -q - $argv
  nvim -q - -c 'copen 30 | cfirst' $argv
end
