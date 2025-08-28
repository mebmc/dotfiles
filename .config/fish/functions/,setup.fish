function ,setup --description 'Setup shell'
  echo "Setup scripts"

  # Pick clone command: prefer jj if present, else git
  if type -q jj
    echo "Using jj"
    set -f CLONE jj git clone
  else if type -q git
    echo "Using git"
    set -f CLONE git clone
  else
    echo "No jj or git found in PATH" >&2
    return 1
  end

  if test -d "$HOME/.scripts"
    echo "Scripts folder exists"
  else
    echo "Installing scripts folder"
    $CLONE git@github.com:mebmc/scripts.git $HOME/.scripts
  end

  if test -d "$HOME/.config/nvim"
    echo "Neovim folder exists"
  else
    echo "Installing neovim folder"
    $CLONE git@github.com:mebmc/nvim.git $HOME/.config/nvim
  end
end
