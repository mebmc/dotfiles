function up
    docker compose up --detach --force-recreate --renew-anon-volumes
end

function down
    docker compose down --remove-orphans
end

function run --wraps="docker run" --description 'run a docker container'
  docker run -it --rm -v (pwd):/workspace $argv
end

function bake --wraps="docker buildx bake" --description 'bake a docker container'
  docker buildx bake
end

function shell --wraps="docker exec"
    echo $argv[1]
    if test -z "$argv[1]"
        docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Image}}"
        echo
        echo "!! Please provide a container name or ID."
    else
        docker exec -it $argv[1] bash
    end
end

# function debug --wraps="docker exec"
function debug
    echo $argv[1]
    if test -z "$argv[1]"
        docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Image}}"
        echo
        echo "!! Please provide a container name or ID."
    else
        docker debug $argv[1]
    end
end

complete -c debug -f -a '(docker ps --format "{{.Names}}")'

function logs --wraps="docker logs"
    if test -z "$argv[1]"
        docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Image}}"
        echo
        echo "!! Please provide a container name or ID."
    else
        docker logs -f $argv[1]
    end
end
