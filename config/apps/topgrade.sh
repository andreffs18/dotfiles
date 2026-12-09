#!/usr/bin/env bash

# Symlink the topgrade config (used by the `update` function) from the dotfiles into ~/.config.
# An existing real file is moved to topgrade.toml.bak so nothing is lost.
mkdir -p ~/.config
if [ -e ~/.config/topgrade.toml ] && [ ! -L ~/.config/topgrade.toml ]; then
  mv ~/.config/topgrade.toml ~/.config/topgrade.toml.bak
fi
ln -sfn "$DIRECTORY/config/topgrade/topgrade.toml" ~/.config/topgrade.toml

log.success "topgrade config linked!"
