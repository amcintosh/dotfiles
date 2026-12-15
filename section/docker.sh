# Rancher Desktop
if [[ -d "$HOME/.rd/bin" ]]; then
    export PATH="$HOME/.rd/bin:$PATH"
fi

if [[ -x $(command -v podman) ]]; then
    alias docker='podman'

    if [[ "$OS_NAME" = "Darwin" ]]; then
        export DOCKER_HOST=unix://$(podman machine inspect --format '{{.ConnectionInfo.PodmanSocket.Path}}')
    else
        export DOCKER_HOST=unix:///run/user/$(id -u)/podman/podman.sock
    fi
fi

alias docker-stop-all='docker stop `docker ps -q`'
alias docker-kill-all='docker kill `docker ps -q`'
alias docker-free-space='docker rmi `docker images --quiet --filter "dangling=true"`'
