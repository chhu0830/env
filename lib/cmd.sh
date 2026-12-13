#!/bin/bash

# Source this file at the end of your script
#
# Define your own functions with name start with `_`, or by putting
# scripts under the folder with the same name of your script with a 
# prepending dot or under the path of environment variable `cmdpath`.

_help() {
  echo "usage: ${pcmd}[${buildin}$([[ -n ${buildin} ]] && [[ -n ${cmdlist} ]] && echo -n '|')${cmdlist}]"
}

default() {
  _help
}

cmd() {
  # cd $(dirname $(realpath ${0}))
  export pcmd="${pcmd}$(basename $(caller | cut -d " " -f 2) .sh) "

  cmdpath="${cmdpath:-./.$(basename ${0} .sh)}"
  cmdlist=$(ls -m ${cmdpath} 2> /dev/null | sed -e 's/\.sh, /|/g' | sed -e 's/\.sh//g')
  buildin=$(declare -F -p | cut -d " " -f 3 | grep ^_ | tr -d '_' | tr '\n' '|' | sed 's/|$//')

  shopt -s extglob
  case ${1} in
    '')
      default
      ;;
    $(echo "@($buildin)"))
      _${1} ${@:2}
      ;;
    $(echo "@($cmdlist)"))
      bash ${cmdpath}/${1}.sh ${@:2}
      ;;
    *)
      _help
      ;;
  esac
}

# if [[ "${0}" == "${BASH_SOURCE[0]}" ]]; then
#   cmd ${@}
# fi
cmd ${@}
