function ,update_prompt --description 'Setup shell'
  echo "Setup prompts"
  if type -q mise
    mise activate fish > $HOME/.config/fish/conf.d/mise.fish
  end
end
