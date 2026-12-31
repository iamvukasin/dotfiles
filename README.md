# Vukašin's dotfiles

<p align="center">
    <img src="assets/screenshot.png?raw=true" alt="Screenshot" />
</p>

Personal macOS dotfiles and setup scripts. Review the scripts before running them, especially if you already have shell or editor settings you want to keep.

## Setup

Use Zsh on macOS with an administrator account. If Git isn't available, run `xcode-select --install` and wait for the Command Line Tools installation to finish.

```zsh
git clone https://github.com/iamvukasin/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Run these commands one at a time in the same shell. The scripts install development tools and desktop apps, upgrade existing packages, and configure the shell and background services. Review the scripts for the current package lists.

```zsh
source install.sh
source brew.sh
```

For Mac App Store apps, sign in to the App Store first. The apps must already be associated with your account.

```zsh
source mas.sh
```

### Apply settings

`bootstrap.sh` pulls from `origin/master`, copies dotfiles into your home directory, and reloads `.zshrc`. Keep machine-specific shell settings in `~/.extra`, which the sync skips.

```zsh
source bootstrap.sh
```

Open and quit each editor you want to configure so it creates its settings directory. `config.sh` replaces `settings.json` for supported editors and skips missing directories. The editor settings use Monaspace Neon, installed by `brew.sh`. Both copy scripts prompt before overwriting files.

For Claude Code, `config.sh` disables commit and pull request attribution, including session links. It updates only the `attribution` section of `~/.claude/settings.json` and respects `CLAUDE_CONFIG_DIR` if set.

For iTerm2, `config.sh` uses Node.js from `brew.sh` to combine `.config/Ayu Mirage.itermcolors` with the Menlo 14 profile in `.config/iterm2/`. Rerun it after editing either file. To use Ayu Mirage for new sessions, select it in iTerm2 → Settings → Profiles and choose Other Actions → Set as Default.

```zsh
source config.sh
```

### Optional macOS preferences

Review `.macos` before running `zsh .macos`. It changes system preferences, including the computer name and time zone (Europe/Belgrade), and quits System Settings. Log out and back in for changes to take effect. You can also import the color scheme in `.config` manually if your terminal supports `.itermcolors` files.

### Optional agent and model exclusions

Run `./exclusions.sh` to check Time Machine status for caches and agent data. Both exclusion modes include `~/.cache/huggingface`, `~/.ollama/models` (or `$OLLAMA_MODELS` if set) and `~/.cache/mlx`. Missing folders and symlinks are skipped.

- `./exclusions.sh --time-machine` asks before excluding each included folder. **This can leave settings, sessions and other local work out of future backups.** The exclusion follows the folder if moved. To undo one you added, run `tmutil removeexclusion "$HOME/.codex"` with the appropriate path.
- `./exclusions.sh --spotlight` opens Spotlight settings and lists paths to add manually under [Search Privacy](https://support.apple.com/guide/mac-help/mchl1bb43b84/mac).

## Updating

To refresh the dotfiles and editor settings without confirmation, run both commands from the repository.

```zsh
cd ~/dotfiles
source bootstrap.sh --force && source config.sh --force
```

## Thanks to

* [Mathias Bynens](https://mathiasbynens.be/) and his [dotfiles repository](https://github.com/mathiasbynens/dotfiles)

## License

The repository is released under the [MIT license](LICENSE).
