#!/usr/bin/env bash

# Symlink the cmux config from the dotfiles into ~/.config/cmux
# An existing real file is moved to <name>.bak so nothing is lost.
CMUX_SRC=$DIRECTORY/config/cmux
mkdir -p ~/.config/cmux

link() {
  local src="$1" dest="$2"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    mv "$dest" "$dest.bak"
  fi
  ln -sfn "$src" "$dest"
}

link "$CMUX_SRC/cmux.json" ~/.config/cmux/cmux.json

log.success "cmux config linked!"
