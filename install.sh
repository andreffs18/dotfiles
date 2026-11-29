#!/usr/bin/env bash
export DIRECTORY=~/.dotfiles
export APPLE_ID=andreffs18@gmail.com
export REPOSITORY=git@github.com:andreffs18/dotfiles.git

# Helper function to prompt user for confirmation
prompt_user() {
    local message="$1"
    echo ""
    echo "🤔 $message"
    read -p "   Press Y or Enter to continue, or any other key to skip: " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]] || [[ -z $REPLY ]]; then
        return 0
    else
        echo "⏭️  Skipping this step..."
        return 1
    fi
}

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
  if prompt_user "Directory exists. Pull latest changes from repository?"; then
    echo "🌀 Pulling from repository..."
    pushd "$DIRECTORY" > /dev/null
    git pull
    popd > /dev/null
  fi
else
  if prompt_user "Directory does not exist. Clone dotfiles repository?"; then
    echo "✨ Creating directory and cloning repository..."
    mkdir "$DIRECTORY"
    pushd "$DIRECTORY" > /dev/null
    git clone $REPOSITORY .
    popd > /dev/null
  else
    echo "❌ Cannot continue without dotfiles repository. Exiting."
    exit 1
  fi
fi

# Symlink all git configuration files to our home directory
ln -sfv $DIRECTORY/config/git/.gitignore_global ~
ln -sfv $DIRECTORY/config/git/.gitconfig ~

# Now let's symlink all our dotfiles to the directory where they are expected (our home directory)
if prompt_user "Symlink dotfiles to home directory?"; then
    for FILE in $DIRECTORY/config/system/.*; do
      [ -f "$FILE" ] && ln -sfv $FILE ~
    done

    # Symlink all git configuration files to our home directory
    # ln -sfv $DIRECTORY/config/git/.gitignore_global ~
    # ln -sfv $DIRECTORY/config/git/.gitconfig ~
fi

# Initialize dotfiles
if prompt_user "Initialize dotfiles (source ~/.bashrc)?"; then
    source ~/.bashrc
fi

# Setup MacOS settings for the first time
if prompt_user "Apply MacOS system settings and preferences?"; then
    source $DIRECTORY/config/mac/osx
fi

# Install brew and all apps on Brewfile, Caskfile and Masfile
if prompt_user "Install Homebrew and all apps (Brewfile, Caskfile, Masfile)?"; then
    source $DIRECTORY/install/apps
fi

# Install and configure all apps that require custom setup
if prompt_user "Install and configure Oh My Zsh?"; then
    source $DIRECTORY/config/apps/oh-my-zsh.sh
fi

if prompt_user "Configure Homebrew settings?"; then
    source $DIRECTORY/config/apps/brew.sh
fi

if prompt_user "Install Pure prompt theme?"; then
  if ! command -v prompt >/dev/null 2>&1; then
    # `prompt` command not available → run your Pure prompt setup
    source "$DIRECTORY/config/apps/pure-prompt.sh"
  else
    log.info "Pure prompt already available, skipping installation."
  fi
fi

if prompt_user "Pull secrets from Bitwarden Secrets Manager?"; then
    source $DIRECTORY/config/apps/bitwarden.sh
fi

if prompt_user "Configure SSH settings?"; then
    source $DIRECTORY/config/apps/ssh.sh
fi

if prompt_user "Install Exercism CLI?"; then
    source $DIRECTORY/config/apps/exercism.sh
fi

if prompt_user "Link Claude Code skills and settings?"; then
    source $DIRECTORY/config/apps/claude.sh
fi

if prompt_user "Configure Dock utilities?"; then
    source $DIRECTORY/config/apps/dockutil.sh
fi

if prompt_user "Startup Rectangle?"; then
    source $DIRECTORY/config/apps/rectangle.sh
fi

open -a "Unsplash Wallpapers"


# Reminder to install missing apps, suggest updating and restart
log.success "Mac os configured! 🔮\n To update software run 'sudo softwareupdate -i -a'."

# Prompt for final reboot
if prompt_user "Reboot computer to complete setup?"; then
    log.success "Restarting computer..." | lolcat
    for i in {10..1}; do echo "  Rebooting in $i..."; sleep 1; done
    log.success "👋"
    sudo reboot
else
    log.success "Setup complete! You may want to reboot later to ensure all changes take effect."
fi
