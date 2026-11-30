#!/usr/bin/env bash
# Use the SSH key stored in Bitwarden (desktop app > Settings > Enable SSH agent)
# and check that it can log in to the git hosts and the homelab machines.

# Direct-download build socket path (the App Store build uses a different one)
export SSH_AUTH_SOCK=~/.bitwarden-ssh-agent.sock
SSH_TARGETS=(
  # development access
  git@github.com
  git@gitlab.com
  # homelab
  mana@192.168.1.101
  mene@192.168.1.102
  mini@192.168.1.103
)

if [ ! -S "$SSH_AUTH_SOCK" ]; then
  log.fail "😭 Bitwarden SSH agent not found. Open Bitwarden, log in and enable Settings > Enable SSH agent"
  return 1
fi

if ! ssh-add -l > /dev/null; then
  log.fail "😭 Bitwarden SSH agent has no keys. Unlock the vault and add an SSH key item"
  return 1
fi
log.info "Keys offered by the Bitwarden agent:"
ssh-add -l

# Make ssh use the Bitwarden agent for these hosts in every shell. Other hosts keep the system agent.
SSH_CONFIG=~/.ssh/config
if ! grep -qs "IdentityAgent $SSH_AUTH_SOCK" "$SSH_CONFIG"; then
  hosts=""
  for target in "${SSH_TARGETS[@]}"; do
    hosts="$hosts ${target#*@}"
  done
  mkdir -p ~/.ssh && chmod 700 ~/.ssh
  printf '\n# Use the Bitwarden SSH agent for these hosts (added by dotfiles ssh.sh)\nHost%s\n  IdentityAgent %s\n' "$hosts" "$SSH_AUTH_SOCK" >> "$SSH_CONFIG"
  chmod 600 "$SSH_CONFIG"
  log.info "Added Bitwarden IdentityAgent block to $SSH_CONFIG"
fi

for target in "${SSH_TARGETS[@]}"; do
  # -v prints which key the server accepted; </dev/null makes the remote shell exit right away
  output=$(ssh -v -T -o ConnectTimeout=5 $target < /dev/null 2>&1)
  if [[ "$output" == *"Authenticated to"* ]]; then
    accepted=$(grep "Server accepts key" <<< "$output")
    log.success "$target logged in with key: ${accepted#*key: }"
  else
    log.fail "😭 $target failed: ${output##*$'\n'}"
  fi
done
