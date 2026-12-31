#!/usr/bin/env zsh

cd "${0:A:h}" || return 1

git pull origin master || return 1

if [[ $1 != --force && $1 != -f ]]; then
    read -q "?Overwrite dotfiles in your home directory? (y/n) " || { echo; return 0; }
    echo
fi

rsync --exclude ".config/claude/" \
    --exclude ".config/iterm2/" \
    --exclude ".config/vscode/" \
    --exclude ".config/*.itermcolors" \
    --exclude ".git/" \
    --exclude "assets/" \
    --exclude ".DS_Store" \
    --exclude ".editorconfig" \
    --exclude ".extra" \
    --exclude "bootstrap.sh" \
    --exclude "brew.sh" \
    --exclude "config.sh" \
    --exclude "exclusions.sh" \
    --exclude "install.sh" \
    --exclude "mas.sh" \
    --exclude "README.md" \
    --exclude "LICENSE" \
    -avh --no-perms . ~ || return 1
source ~/.zshrc
