#!/usr/bin/env bash
export DIRECTORY=~/.dotfiles
export APPLE_ID=andreffs18@gmail.com
export REPOSITORY=git@github.com:andreffs18/dotfiles.git

# Before everything, let's install the latest version of xcode and SignIn into appstore
# You can get more info about xcode here https://developer.apple.com/library/archive/technotes/tn2339/_index.html
if [[ "$(xcode-select --print-path > /dev/null 2>&1; echo $?)" -ne 0 ]]; then
  echo "🖥  Xcode not found... installing it!"
  echo "🚨 (re-run this script after xcode installation is complete) 🚨"
  xcode-select --install  >/dev/null 2>&1
  exit 1
fi

# Let's create the ~/.dotfiles folder to store cloned dotfiles
if [ -d "$DIRECTORY" ]; then
  echo "🌀 Pulling from repository..."
  git -C "$DIRECTORY" pull
else
  echo "✨ Creating directory and cloning repository..."
  git clone $REPOSITORY "$DIRECTORY" || exit 1
fi

# Symlink all git configuration files to our home directory
ln -sfv $DIRECTORY/config/git/.gitignore_global ~
ln -sfv $DIRECTORY/config/git/.gitconfig ~

# Now let's symlink all our dotfiles to the directory where they are expected (our home directory)
for FILE in $DIRECTORY/config/system/.*; do
  [ -f "$FILE" ] && ln -sfv $FILE ~
done

# Symlink all git configuration files to our home directory
# ln -sfv $DIRECTORY/config/git/.gitignore_global ~
# ln -sfv $DIRECTORY/config/git/.gitconfig ~

# Initialize dotfiles
source ~/.bashrc

# Setup MacOS settings for the first time
source $DIRECTORY/config/mac/osx

# Install brew and everything listed in the Brewfile
source $DIRECTORY/install/apps

# Install and configure all apps that require custom setup
source $DIRECTORY/config/apps/oh-my-zsh.sh

source $DIRECTORY/config/apps/bitwarden.sh

source $DIRECTORY/config/apps/ssh.sh

source $DIRECTORY/config/apps/exercism.sh

source $DIRECTORY/config/apps/claude.sh

source $DIRECTORY/config/apps/topgrade.sh

source $DIRECTORY/config/apps/cmux.sh

source $DIRECTORY/config/apps/dockutil.sh

source $DIRECTORY/config/apps/rectangle.sh

open -a "Unsplash Wallpapers"


# Reminder to install missing apps, suggest updating and restart
log.success "Mac os configured! 🔮\n To update software run 'sudo softwareupdate -i -a'."

log.success "Setup complete! Reboot later to ensure all changes take effect."
