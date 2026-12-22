# ZSH Settings

This repository contains my ZSH settings.


## Installation

Run the following to install the ZSH settings:

    git clone https://github.com/dannyvanderheiden/.zsh.git ~/.zsh

    cd ~/.zsh

    ./script/install

The installation will symlink `~/.zshrc` and install the packages in the
`Brewfile`. Install [Homebrew](https://brew.sh) first.

Personal settings are not in git. Copy `config/personal.zsh` from another
machine, or start from `config/personal.example.zsh`.


## Upgrading

First get the latest version:

    cd ~/.zsh
    git pull origin master


Run the installation, which will automatically install the new dot files.

    cd ~/.zsh
    ./script/install
