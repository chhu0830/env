function goenv_init_path {
PATH="$(bash --norc -ec 'IFS=:; paths=($PATH);
for i in ${!paths[@]}; do
if [[ ${paths[i]} == "''${GOENV_ROOT}/shims''" ]]; then unset '\''paths[i]'\''; fi;
done;
echo "${paths[*]}"')"
export PATH="${GOENV_ROOT}/shims:$(go env GOPATH)/bin:${PATH}"
}

export GOENV_GOMOD_VERSION_ENABLE=1
export GOENV_GOPATH_PREFIX="${HOME}/.go"
export GOENV_ROOT="${HOME}/.goenv"
export PATH="${GOENV_ROOT}/bin:${PATH}"
type goenv &> /dev/null && eval "$(goenv init -)"
type goenv &> /dev/null && goenv_init_path
# export PATH="${GOROOT:+${GOROOT}/bin:}${PATH}"
# export PATH="${PATH}${GOPATH:+:${GOPATH}/bin}"
