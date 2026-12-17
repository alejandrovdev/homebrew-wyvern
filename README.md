# homebrew-wyvern

The [Homebrew](https://brew.sh) tap for Wyvern: one command, `wyvern`, for your Claude Code sessions.

Wyvern's own repository is private. Homebrew clones it with git, so git needs credentials for
github.com on the machine that installs it (`gh auth setup-git`, or a credential helper that
already serves `https://github.com`).

## Install

```sh
brew install alejandrovdev/wyvern/wyvern
wyvern --version
wyvern setup
```

`wyvern setup` installs Wyvern's Claude Code plugin once per machine; `wyvern init` links a project.

## Upgrade

```sh
brew update
brew upgrade wyvern
wyvern setup
```

Run `wyvern setup` after every upgrade: it rewrites the plugin with the new version's hooks.

## Uninstall

Take Wyvern's plugin out first: its hooks run the installed command.

```sh
wyvern uninstall
brew uninstall wyvern
brew untap alejandrovdev/wyvern
```

## Releases

`Formula/wyvern.rb` is rendered by Wyvern's release command at each release and never edited here.
