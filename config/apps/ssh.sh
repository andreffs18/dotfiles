#!/usr/bin/env bash

if [ -f ~/.ssh/id_rsa ]; then
  # Set my ~/.ssh/id_rsa as my private key to the SSH Agent
  ssh-add --apple-use-keychain  ~/.ssh/id_rsa

  # Check github connection
  ssh -T git@github.com

  log.success "ssh configured!"
else
  log.fail "😭 ssh was not configured! ~/.ssh/id_rsa not found"
fi
