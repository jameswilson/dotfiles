#!/usr/bin/env sh
#echo ~/.profile

# Add XDG Base Directory Specification to MacOs
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$(getconf DARWIN_USER_CACHE_DIR)}"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export DDEV_XDG_CONFIG_HOME="${DDEV_XDG_CONFIG_HOME:-$XDG_CONFIG_HOME}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_DATA_DIRS="${XDG_DATA_DIRS:-/usr/local/share/:/usr/share/}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-$(getconf DARWIN_USER_TEMP_DIR)}"

# Move Composer home to XDG Base Directory Specification.
export COMPOSER_HOME="${COMPOSER_HOME:-$XDG_CONFIG_HOME/composer}"

# Move a directory to the requested position in PATH without duplicates.
function pathmunge() {
  local remaining=":$PATH:" before
  while :; do
    before="${remaining%%:"$1":*}"
    [ "$before" = "$remaining" ] && break
    remaining="$before:${remaining#*:"$1":}"
  done
  if [ "$remaining" = ":" ]; then
    PATH="$1"
    return
  fi
  remaining="${remaining#:}"
  remaining="${remaining%:}"

  if [ "$2" = "after" ]; then
    PATH="$remaining:$1"
  else
    PATH="$1:$remaining"
  fi
}

# Load tool configuration after defining shared variables and pathmunge.
source "$HOME/.environment"
