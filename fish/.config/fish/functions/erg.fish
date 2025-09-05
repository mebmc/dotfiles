function erg -a search --wraps=nvim --description 'grep quickfix'
  set output (rg "$search" --vimgrep)
  if test (count $output) -gt 0
    printf '%s\n' $output | nvim -q - -c 'copen 30 | cfirst'
  else
    echo "No matches found"
  end
end
