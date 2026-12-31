# HerdOfMacs Homebrew tap

[![Install test](https://github.com/herdofmacs/homebrew-tap/actions/workflows/install.yml/badge.svg)](https://github.com/herdofmacs/homebrew-tap/actions/workflows/install.yml)

[HerdOfMacs](https://github.com/herdofmacs) monitors an always-on Apple Silicon Mac, keeps
its software up to date and starts Claude or Codex sessions that you control from your
phone. This tap installs the signed and notarized app and its `herd` command.

## Install

You need an Apple Silicon Mac with macOS 13 or later.

```bash
brew tap dotsecenv/tap
brew trust --cask herdofmacs/tap/herdofmacs dotsecenv/tap/dotsecenv
brew install --cask herdofmacs/tap/herdofmacs
herd read status
```

The first line and the second cask are for [dotsecenv](https://dotsecenv.com), which `herd`
uses to read its Telegram secrets from an encrypted vault. Homebrew installs it with
HerdOfMacs, but only from a tap that you added, and loads a third-party cask only after
you trust it.

`herd read status` works at once. To start the background jobs, the menu bar app and the
Telegram bot, continue with step 3 of the
[quickstart](https://github.com/herdofmacs/herdofmacs#quickstart).

If another tool on your Mac is called `herd`, use `herdofmacs`: it is the same program.

## Upgrade

```bash
brew upgrade --cask herdofmacs/tap/herdofmacs
```

The weekly `herd run update` job also does this, once you give HerdOfMacs the App Management
permission. `herd check permissions` checks it and opens the right page in System Settings.

## Uninstall

The [quickstart](https://github.com/herdofmacs/herdofmacs#quickstart) shows how to stop the
background jobs first. Then:

```bash
brew uninstall --cask herdofmacs
```

This keeps your settings and history. `brew uninstall --zap --cask herdofmacs` stops the
jobs and also moves `~/.config/herdofmacs` and `~/.local/share/herdofmacs` to the Trash.
Check them first: a GnuPG folder or vault that you keep there goes too.

## If it fails

| Message | Fix |
|---|---|
| `This command requires the tap dotsecenv/tap` | Run the `brew tap` line above |
| `Refusing to load cask dotsecenv/tap/dotsecenv from untrusted tap` | Run the `brew trust` line above |
| `Refusing to load cask herdofmacs/tap/herdofmacs from untrusted tap` | Run the `brew trust` line above |

Report anything else in [herdofmacs/herdofmacs](https://github.com/herdofmacs/herdofmacs/issues).
The release workflow there writes `Casks/herdofmacs.rb`, so propose changes to the cask in
its template, `app/herdofmacs.rb`.
