#!/usr/bin/env bash

VERSION="0.1.0"

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
: ${CUSTOM_PACKAGE_MANAGER_PACKAGES="$SCRIPT_DIR/packages"}

is_installed() {
  command -v "$1" &>/dev/null
}

list() {
  local packages=$SCRIPT_DIR/packages/*

  if [ -n "$1" ]; then
    case $1 in
      --installed)
        for package_dir in $packages; do
          local package=$(basename "$package_dir")
          if is_installed $package; then
            echo $package
          fi
        done
        ;;
      *)
        echo "Argument '$1' is not recognized!" >&2
        ;;
    esac
  else
    for package in $packages; do
      echo $(basename "$package")
    done
  fi
}

run() {
  local package="$1"
  local command="$2"
  local dir="$SCRIPT_DIR/packages/$package"

  if [ -d "$dir" ]; then
    local script="$dir/$command.bash"

    if [ -f "$script" ]; then
      source "$script" "${@:3}"
    else
      echo "Command '$command' is not available for package '$package'!" >&2
    fi
  else
    echo "Package '$package' is not available!" >&2
  fi
}

case $1 in
  --help | -h)
    cat "$SCRIPT_DIR/help.txt"
    ;;
  --version | -v)
    echo "$VERSION"
    ;;
  build | b)
    ln -s cpm.bash cpm
    ;;
  install | i)
    run $2 install
    ;;
  list | l)
    list "${@:2}"
    ;;
  remove | r)
    run $2 remove
    ;;
  upgrade | u)
    run $2 upgrade
    ;;
  *)
    echo "Command '$1' is not recognized!" >&2
    ;;
esac
