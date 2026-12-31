#!/usr/bin/env zsh

() {
    local settings="$1/.config/vscode/settings.json"
    shift
    local editor dest

    if [[ $1 != --force && $1 != -f ]]; then
        read -q "?Overwrite Grok Build and VS Code settings? (y/n) " || { echo; return 0; }
        echo
    fi

    for editor in "Grok Build" Code; do
        dest="$HOME/Library/Application Support/$editor/User"
        # Some Grok Build installs retain the original user directory.
        if [[ $editor == "Grok Build" && ! -d $dest && -d "/Applications/Grok Build.app" ]]; then
            dest="$HOME/Library/Application Support/Cursor/User"
        fi
        if [[ ! -d $dest ]]; then
            echo "Skipping missing directory: $dest"
            continue
        fi

        rsync -avh --no-perms "$settings" "$dest/" || return 1
    done
} "${0:A:h}" "$@"
