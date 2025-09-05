function dive --description 'Dive docker images'
  docker run -ti --rm -v $HOME/.config/dive/:/root/.config/dive/ -v /var/run/docker.sock:/var/run/docker.sock docker.io/wagoodman/dive $argv
end
