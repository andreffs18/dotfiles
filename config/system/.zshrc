# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:/usr/local/bin:$PATH
# Homebrew environment. /usr/local (Intel brew) is listed first on purpose: this Mac has both brews
# and the Intel one is still the one in use. Swap the order once everything moved to /opt/homebrew.
for brew_prefix in /usr/local /opt/homebrew; do
  if [ -x "$brew_prefix/bin/brew" ]; then
    eval "$("$brew_prefix/bin/brew" shellenv)"
    break
  fi
done
unset brew_prefix
# Path to your oh-my-zsh installation.
export ZSH=/Users/$USER/.oh-my-zsh

# Set name of the theme to load. Optionally, if you set this to "random"
# it'll load a random theme each time that oh-my-zsh is loaded.
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
# Turn of zsh theme so Pure Prompt can run
# ZSH_THEME="robbyrussell"
# ZSH_THEME="amuse"

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Timestamp shown in the `history` output. Any strftime format works here (oh-my-zsh passes it to `fc -t`).
# bash reads the same format from HISTTIMEFORMAT (exported so bash started from zsh inherits it).
HIST_STAMPS="%Y-%m-%d %H:%M:%S"
export HISTTIMEFORMAT="$HIST_STAMPS "

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# Plugins page: https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins
# plugins=(git colored-man colorize pip python brew osx zsh-syntax-highlighting)
plugins=(
    tt
    git
    extract
    history
    colorize
    kube-ps1
    zsh-completions
    zsh-autosuggestions
    zsh-syntax-highlighting
)
source $ZSH/oh-my-zsh.sh

autoload -U compinit && compinit

# Pure Prompt Configuration
# more can be found here: https://github.com/sindresorhus/pure#getting-started
autoload -U promptinit; promptinit
# change the path color; change the color for both 'prompt:success' and 'prompt:error'
zstyle :prompt:pure:path color white
zstyle :prompt:pure:prompt:success color green
zstyle :prompt:pure:prompt:error color red
PURE_CMD_MAX_EXEC_TIME=1
prompt pure

PROMPT='$(kube_ps1) '$PROMPT
RPROMPT=''

source ~/.bash_profile
source $DIRECTORY/config/apps/speed-pasting-zsh.sh

. "$HOME/.local/bin/env"

export PATH="$HOME/.rd/bin:$PATH"
# Make sure my var run docker.sock is symlinked to /var/run/docker.sock
# sudo ln -s -f $HOME/.rd/docker.sock /var/run/docker.sock

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/shims:$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Suppress the "Last login:" line macOS prints on every new terminal session.
# ~/.hushlogin just needs to exist — its presence is the signal to the OS to stay quiet.
[[ -f ~/.hushlogin ]] || touch ~/.hushlogin

#################### Custom user settings ####################
# Source My Secrets
source ~/.secrets
# Must come after ~/.secrets / the Unbabel configs, which define the POETRY_* variable it copies
export GITLAB_USER_TOKEN=$POETRY_HTTP_BASIC_GITLAB_PASSWORD

# Welcome message
olhaaqui

# Load random article from Feedly "Saved for Later" tag
sfl 1

# Every X days, offer to run `update` using `topgrade``
update --if-due
