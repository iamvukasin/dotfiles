#!/usr/bin/env zsh

() {
    local settings="$1/.config/vscode/settings.json"
    local profile="$1/.config/iterm2/Ayu Mirage.json"
    local colors="$1/.config/Ayu Mirage.itermcolors"
    local profiles="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
    shift
    local editor dest

    if [[ $1 != --force && $1 != -f ]]; then
        read -q "?Overwrite the iTerm2 Ayu Mirage profile and Grok Build and VS Code settings? (y/n) " || { echo; return 0; }
        echo
    fi

    if [[ -d /Applications/iTerm.app || -d $profiles ]]; then
        mkdir -p "$profiles" || return 1
        node - "$profile" "$colors" "$profiles/Ayu Mirage.json" <<'NODE' || return 1
const { readFileSync, writeFileSync } = require('node:fs')
const { execFileSync } = require('node:child_process')
const [profile, colors, output] = process.argv.slice(2)
const config = JSON.parse(readFileSync(profile, 'utf8'))
const palette = execFileSync('/usr/bin/plutil', ['-convert', 'json', '-o', '-', colors])
Object.assign(config.Profiles[0], JSON.parse(palette))
writeFileSync(output, JSON.stringify(config, null, 2) + '\n')
NODE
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
