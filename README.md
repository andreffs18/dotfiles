<h1 align="center">
  <a href="https://github.com/andreffs18/dotfiles">
    <img src="https://repository-images.githubusercontent.com/8196606/94ea9d00-7b04-11e9-8de7-a7852d3ab92d" width="400">
  </a>
  <br><br>
</h1>

<h4 align="center">
 It takes the effort out of installing and configuring a new Mac.<br>Enjoy! 😄
</h4>

<p align="center">
  <a href="#">
    <img src="https://img.shields.io/github/last-commit/andreffs18/dotfiles?style=flat-square" />
  </a>
  <a href="https://github.com/andreffs18/dotfiles/blob/master/LICENSE.md">
    <img src="https://img.shields.io/github/license/andreffs18/dotfiles?color=yellow&style=flat-square" />
  </a>
  <a href="https://twitter.com/andreffs18">
    <img src="https://img.shields.io/badge/twitter-%40andreffs18-00ACEE.svg?style=flat-square" />
  </a>
</p>

<div align="center">
  <h4>
    <a href="#installation">Installation</a> |
    <a href="#functionality">Functionality</a> |
    <a href="#copypaste-dotfiles">Copy&Paste</a> |
    <a href="#credits">Credits</a>
  </h4>
</div>

<div align="center">
  <sub>Built with ❤︎ by <a href="https://andreffs.com">André Silva</a></sub>
</div>
<br>


## Installation

The first thing we should do is to make sure we have our system updated: **Apple menu () > About This Mac > Software Update**

Secondly, you just need to run the following one-liner:

```shell
bash -c "`curl -fsSL https://raw.githubusercontent.com/andreffs18/dotfiles/master/install.sh`"
```

In case you want to revert this installation just run the "reset.sh" script:

```shell
bash -c "`curl -fsSL https://raw.githubusercontent.com/andreffs18/dotfiles/master/reset.sh`"
```
> ⚠️ `reset.sh` is destructive and asks for no confirmation: besides the `~/.dotfiles` folder and the symlinks it also deletes `~/.ssh`, `~/.aws` and `~/.secrets`. Xcode and all installed apps will still be installed. See [Reset](#reset) for the full list.

### Manual steps

The installer can't do these for you. In this order:

1. Sign in to the **App Store** before installing apps, so the `mas` entries in the Brewfile work.
2. Open **Bitwarden**, log in and turn on **Settings > Enable SSH agent**. `config/apps/ssh.sh` needs the agent to check your keys. (The agent socket path assumes the direct-download build of Bitwarden, not the App Store one.)
3. In the Bitwarden web vault create a **Secrets Manager machine account** and an access token. `config/apps/bitwarden.sh` asks for it and pulls every secret into `~/.secrets`.
4. Import the Terminal profile as described below.

To complete the installation, don't forget to setup the custom Terminal profile by importing the **~/.dotfiles/config/mac/andresilva.terminal** file into **Terminal > Preferences > Profiles > Import**.

> In case you can't find hidden folders, press the same "Command" + "Shift" + "." combination on a Finder window to toggle them visible.

Lastly, on the **Terminal > Preferences > General** Tab, check if the **"Shells open with:"** config is set to "Default login shell" with the `/bin/zsh` defined on the grayed out box. Otherwise, change it to "Command: ```/bin/zsh```".


## Functionality
- Custom Terminal configurations: zsh with [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh/wiki/Installing-ZSH) framework and [pure prompt](https://github.com/sindresorhus/pure) theme.
- Preferred IDE's for development: [PyCharm](https://www.jetbrains.com/pycharm/), [VisualStudio Code](https://code.visualstudio.com/) and [SublimeText2](https://www.sublimetext.com/).
- `kubectl` utils like: [kube-ps1](https://github.com/jonmosco/kube-ps1) prompt and [kubectx](https://github.com/ahmetb/kubectx) to quickly switch between contexts.
- Random emoji "Hello screen" animation (`olhaaqui`).
- Util to open random Feedly "Saved for later" article 🤓 (`sfl`, with stats about the backlog). `update_feedly_token` refreshes the token from Chrome.
- Manage personal secrets using [Bitwarden Secrets Manager](https://bitwarden.com/help/secrets-manager-cli/) command line tools: `update_secrets` pulls them into `~/.secrets`.
- SSH keys served by the [Bitwarden SSH agent](https://bitwarden.com/help/ssh-agent/) for git hosts and homelab machines (`config/apps/ssh.sh`).
- [Claude Code](https://claude.com/claude-code) settings, status line and skills linked into `~/.claude` (`config/apps/claude.sh`), plus third-party skills listed in `config/claude/skills.txt`.
- `update` runs [topgrade](https://github.com/topgrade-rs/topgrade) with `config/topgrade/topgrade.toml` (linked by `config/apps/topgrade.sh`): sudo password asked once up front, no y/N prompts, failed steps don't stop the run.

### Future
- Add dotfiles as brew tap so we can install from [```"$ brew install andreffs18-dotfiles"```](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap).
- Presentation alias that setup computer with key screen cast.
- `npm` useful packages installation like, [terminalizer](https://github.com/faressoft/terminalizer) and [@vue/cli](https://cli.vuejs.org/guide/installation.html).

## Copy&Paste Dotfiles

If you want to have your own dotfiles and feel that this is a good example to start, you need to change a few things and be aware of how this is structured. It's pretty simple and easy to configure your own dotfiles, and the first thing you need to do is **fork this repo.** 😁

### Structure and Lifecycle

#### Directory structure

```
.
├── LICENSE.md
├── README.md
├── install.sh                  # Start point for the whole installation process
├── reset.sh                    # Rollback shell script that removes these dotfiles (destructive, WIP)
├── TASKS                       # Review findings and improvement tasks (finished ones in TASKS/COMPLETED)
├── bin                         # Standalone scripts, not on PATH: run them by path (`sfl` calls the feedly ones)
│   ├── feedly_read_later.py    #  Open random "Saved for later" Feedly articles (`sfl`)
│   ├── refresh_feedly_token.py #  Refresh FEEDLY_TOKEN in Bitwarden from Chrome's localStorage
│   ├── git-churn               #  Most changed files in a repo
│   └── k8s-ip-resolver.sh      #  Find the node/pod/endpoint behind a Kubernetes IP
├── config
│   ├── apps                    # Setup and configure installed apps
│   │   ├── bitwarden.sh        #  Install bws, ask for the machine token and pull secrets into ~/.secrets
│   │   ├── claude.sh           #  Link Claude Code settings, status line and skills into ~/.claude
│   │   ├── dockutil.sh         #  Setup mac dock layout (which apps should appear on the dock)
│   │   ├── exercism.sh         #  Setup exercism token and clone personal repo to ~/projects/exercism
│   │   ├── oh-my-zsh.sh        #  Install Oh-My-Zsh and the zsh-completions plugin
│   │   ├── rectangle.sh        #  Import Rectangle window manager settings
│   │   ├── speed-pasting-zsh.sh#  Speeds up pasting with zsh-autosuggestions (sourced by .zshrc)
│   │   ├── ssh.sh              #  Use the Bitwarden SSH agent and check access to git hosts and homelab
│   │   └── topgrade.sh         #  Link the topgrade config into ~/.config
│   ├── claude                  # Claude Code configuration
│   │   ├── settings.json
│   │   ├── skills              #  Own skills (linked into ~/.claude/skills)
│   │   ├── skills.txt          #  Third-party skills installed with `npx skills add`
│   │   └── statusline.sh
│   ├── git                     # My personal git configuration
│   │   ├── .gitconfig
│   │   └── .gitignore_global
│   ├── mac                     # General mac configs
│   │   ├── andresilva.terminal #  My terminal profile configuration
│   │   ├── osx                 #  Mac Configuration (ui/ux, controls, shortcuts, etc)
│   │   └── rectangle.plist     #  Rectangle settings
│   ├── topgrade                # topgrade config used by `update` (linked to ~/.config/topgrade.toml)
│   │   └── topgrade.toml
│   └── system                  # dotenv files folder
│       ├── .aliases
│       ├── .bash_profile
│       ├── .bashrc
│       ├── .global_exports
│       ├── .functions
│       ├── .logging
│       ├── .mansettings
│       └── .zshrc
└── install                     # Everything installed via Homebrew
    ├── Brewfile                #  One file: taps, formulae, casks and Mac App Store apps
    └── apps                    # Shell script that installs Homebrew and the Brewfile
```

#### Lifecycle

In the next two sections I try my best to explain what each script is doing. Hopefully it will help you figure out how this is working under the hood. If you find it hard to understand or if you have any improvements, let me know!

```mermaid
---
title: ~/.dotfiles/config/system execution flowchart
---
flowchart LR
    zshrc["~/.zshrc"] --> bash_profile["~/.bash_profile"]
    zshrc --> speed_pasting["config/apps/speed-pasting-zsh.sh"]
    bash_profile --> bash_rc["~/.bashrc"]
    bash_rc --> logging["~/.logging"]
    bash_rc --> aliases["~/.aliases"]
    bash_rc --> functions["~/.functions"]
    bash_rc --> global_exports["~/.global_exports"]
    bash_rc --> mansettings["~/.mansettings"]
```

ℹ️ Both **~/work** and **~/projects** folders were created in the `source ~/.dotfiles/config/mac/osx`

##### Install

`install.sh` asks before every step (Enter or `Y` to run it, any other key to skip it), in this order:
- Define environments for installation
- Install xcode command line tools package (then re-run the script)
- Git Clone / Git pull latest version of this repository
- Symlink the git config and all the dotfiles to be accessible from home folder (`~/`)
- Initialize the dotfiles (`source ~/.bashrc`), which defines the `log.*` helpers the other steps use
- Setup MacOS configuration (UI/UX, finder, keyboard, shortcuts, etc)
- Install Homebrew and everything in the Brewfile
- Setups applications with custom configurations (`~/.dotfiles/config/apps`): Oh My Zsh, Bitwarden secrets, SSH, Exercism, Claude Code, Dock, Rectangle
- Finally, offer to reboot (Enter means yes)

##### Reset

`reset.sh` does the following things, in the following order, **without asking for confirmation**:
- Remove all symlinks created (`~/.zshrc*`, `~/.gitconfig`, the dotenv files)
- Remove "oh-my-zsh" framework and configuration files (`~/.oh-my-zsh` and `~/.zsh`)
- Recursively remove the `~/.dotfiles` folder
- Remove the `~/.emoji` folder (the emoji cache of `olhaaqui` now lives in `~/.cache/emoji`, which is left alone)
- Remove `~/.aws`, `~/.ssh`, `~/.unbabelconfigs` and `~/.secrets`
- Uninstall the `lolcat` gem

#### Notes

After forking this repo, you should at least do the following:

1. Change the `APPLE_ID` the top of the `install.sh` file. The one configured is specifically for my use case.
2. Go through the `config/mac/osx` file and adjust the settings to your liking. You can find much more settings at [mathiasbynens](https://github.com/mathiasbynens/dotfiles/blob/master/.macos) example.
3. Take a look at my `config/system/.aliases` and remove what you won't use. Most of them are just for my personal taste. You might want to add your own there.
4. If you need to tweak you `$PATH` you can take a look at `config/system/.zshrc` and `config/system/.global_exports`. All session variables are stored there. Feel free to change and explore other options.
5. Update the `config/apps/dockutil.sh` file to configure you dock. Remove it completely if you prefer the default Dock from Mac.
6. Check out the `install/Brewfile`. You might want to add other apps to install on your machine. Search for apps online to check if is there a way to install them using Homebrew (`brew`/`cask` lines) or Mas (`mas` lines). `brew bundle cleanup --file=install/Brewfile` (a dry run) lists what is installed but not in the file.


If you had any problems with it, feel free to drop me an email or open an issue. I'll try to answer withing a couple of days!

Enjoy your own Dotfiles!


## Credits
- Amazing OpenSource ["Mac Setup guide"](https://sourabhbajaj.com/mac-setup/), https://github.com/sb2nov/mac-setup/
- [Getting started with dotfiles](https://medium.com/@webprolific/getting-started-with-dotfiles-43c3602fd789) (by [L. Kappert](https://github.com/webpro))
- [Dotfiles are meant to be forked](https://zachholman.com/2010/08/dotfiles-are-meant-to-be-forked/) (by [Holman](https://github.com/holman/dotfiles))
- [awesome-dotfiles](https://github.com/webpro/awesome-dotfiles), a curated open source repo with a bunch of good examples.
- The top 3 most forked repos: [Paul Irish](https://github.com/paulirish/dotfiles), [Mathias Bynens](https://github.com/mathiasbynens/dotfiles) and [Lars Kappert](https://github.com/webpro/dotfiles)

and many thanks to the unofficial [dotfiles](https://dotfiles.github.io/) page 👍.
