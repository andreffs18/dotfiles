#!/usr/bin/env bash
# Install bws, ask for this machine's access token and pull secrets into ~/.secrets.
# The token is the only secret entered by hand; `update_secrets` stores it in ~/.secrets.

source $DIRECTORY/config/system/.functions

if ! command -v bws > /dev/null; then
  log.info "Installing bws with cargo"
  cargo install bws --locked
fi

[ -f ~/.secrets ] && source ~/.secrets
if [ -z "$BWS_ACCESS_TOKEN" ]; then
  log.info "Create a machine account token in the Bitwarden web vault (Secrets Manager > Machine accounts)"
  read -rs -p "BWS access token for this machine: " BWS_ACCESS_TOKEN
  echo
fi

if update_secrets "$BWS_ACCESS_TOKEN"; then
  # Source ~/.secrets from zshrc (only once)
  grep -q "source ~/.secrets" ~/.zshrc || printf '\n# Source My Secrets\nsource ~/.secrets\n' >> ~/.zshrc
  log.success "Bitwarden secrets configured!"
else
  log.fail "😭 Bitwarden secrets were not configured!"
fi
