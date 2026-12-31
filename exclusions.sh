#!/usr/bin/env zsh

# Keep options and variables local even when sourced like the other setup scripts.
() {
    emulate -L zsh
    local mode=${1:---status} dir state
    local -i failed=0
    local -a dirs=(
        "$HOME/Library/Caches"
        "$HOME/Library/Application Support/Claude"
        "$HOME/Library/Application Support/Codex"
        "$HOME/Library/Application Support/Antigravity"
        "$HOME/.claude"
        "$HOME/.codex"
        "$HOME/.gemini"
        "$HOME/.cache/huggingface"
        "${OLLAMA_MODELS:-$HOME/.ollama/models}"
        "$HOME/.cache/mlx"
    )

    case $mode in
        --status) print "Time Machine backup status" ;;
        --time-machine)
            print "Excluded folders won't be backed up, including settings and chat history."
            ;;
        --spotlight)
            print "In System Settings → Spotlight → Search Privacy, click +."
            print "Press Shift-Command-G, paste a path below, then select the folder."
            open 'x-apple.systempreferences:com.apple.Spotlight-Settings.extension' || failed=1
            ;;
        *)
            print -u2 "Usage: ./exclusions.sh [--status|--time-machine|--spotlight]"
            return 2
            ;;
    esac

    for dir in "${dirs[@]}"; do
        if [[ ! -d $dir || -L $dir ]]; then
            [[ $mode == --status ]] && print -r -- "[Skipped]   $dir"
            continue
        fi
        if [[ $mode == --spotlight ]]; then
            print -r -- "$dir"
            continue
        fi

        state=$(LC_ALL=C tmutil isexcluded "$dir") || { failed=1; continue; }
        print -r -- "$state"
        [[ $mode == --time-machine && $state == '[Included]'* ]] || continue
        if read -q "?Exclude this folder from Time Machine? (y/N) "; then
            echo
            tmutil addexclusion "$dir" || failed=1
        else
            echo
        fi
    done
    return $failed
} "$@"
